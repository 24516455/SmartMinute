from pathlib import Path
from uuid import uuid4

from fastapi import APIRouter, Depends, File, Form, HTTPException, UploadFile
from fastapi.responses import FileResponse
from sqlalchemy.orm import Session

from app.deps import get_current_active_user, get_db
from app.models.audio import AudioFile
from app.models.audio_segment import AudioSegment
from app.schemas.audio import AudioRead, AudioSegmentRead
from app.services.audio_processing import get_audio_duration_seconds, preprocess_audio
from app.services.transcription import transcribe_audio_chunks

router = APIRouter(tags=["audio"])
UPLOAD_DIR = Path('uploads')
PROCESSED_DIR = Path('uploads/processed')
UPLOAD_DIR.mkdir(exist_ok=True)
PROCESSED_DIR.mkdir(parents=True, exist_ok=True)


@router.get('/audio-list', response_model=list[AudioRead])
def list_audio_files(db: Session = Depends(get_db), _user=Depends(get_current_active_user)):
    return db.query(AudioFile).order_by(AudioFile.id.desc()).all()


@router.post('/audio/upload', response_model=AudioRead)
async def upload_audio(
    meeting_id: int = Form(...),
    file: UploadFile = File(...),
    db: Session = Depends(get_db),
    _user=Depends(get_current_active_user),
):
    if not file.filename:
        raise HTTPException(status_code=400, detail='Missing filename')

    suffix = Path(file.filename).suffix
    stored_name = f'{uuid4().hex}{suffix}'
    stored_path = UPLOAD_DIR / stored_name

    content = await file.read()
    stored_path.write_bytes(content)

    audio = AudioFile(
        meeting_id=meeting_id,
        filename=stored_name,
        original_filename=file.filename,
        file_path=str(stored_path),
        file_size=len(content),
        duration_seconds=int(get_audio_duration_seconds(str(stored_path))),
        status='uploaded',
        transcript_text=None,
    )
    db.add(audio)
    db.commit()
    db.refresh(audio)
    return audio


@router.post('/audio/{audio_id}/process', response_model=AudioRead)
def process_audio(audio_id: int, db: Session = Depends(get_db), _user=Depends(get_current_active_user)):
    audio = db.query(AudioFile).filter(AudioFile.id == audio_id).first()
    if audio is None:
        raise HTTPException(status_code=404, detail='Audio not found')

    audio.status = 'processing'
    db.commit()
    db.refresh(audio)

    chunk_dir = PROCESSED_DIR / str(audio.id)
    chunk_paths = preprocess_audio(audio.file_path, str(chunk_dir))
    transcript_text, segments_payload = transcribe_audio_chunks(chunk_paths)

    db.query(AudioSegment).filter(AudioSegment.audio_id == audio.id).delete()

    for item in segments_payload:
        db.add(AudioSegment(
            audio_id=audio.id,
            segment_index=item['segment_index'],
            start_seconds=item['start_seconds'],
            end_seconds=item['end_seconds'],
            text=item['text'],
            chunk_file_path=chunk_paths[item['segment_index'] - 1] if item['segment_index'] - 1 < len(chunk_paths) else None,
        ))

    audio.transcript_text = transcript_text
    audio.status = 'transcribed'
    db.commit()
    db.refresh(audio)
    return audio


@router.get('/audio/{audio_id}/segments', response_model=list[AudioSegmentRead])
def list_audio_segments(audio_id: int, db: Session = Depends(get_db), _user=Depends(get_current_active_user)):
    return db.query(AudioSegment).filter(AudioSegment.audio_id == audio_id).order_by(AudioSegment.segment_index.asc()).all()


@router.get('/audio/{audio_id}')
def get_audio(audio_id: int, db: Session = Depends(get_db), _user=Depends(get_current_active_user)):
    audio = db.query(AudioFile).filter(AudioFile.id == audio_id).first()
    if audio is None:
        raise HTTPException(status_code=404, detail='Audio not found')
    return audio


@router.get('/audio/{audio_id}/file')
def get_audio_file(audio_id: int, db: Session = Depends(get_db), _user=Depends(get_current_active_user)):
    audio = db.query(AudioFile).filter(AudioFile.id == audio_id).first()
    if audio is None:
        raise HTTPException(status_code=404, detail='Audio not found')
    file_path = Path(audio.file_path)
    if not file_path.exists():
        raise HTTPException(status_code=404, detail='Audio file missing')
    return FileResponse(path=str(file_path), filename=audio.original_filename)
