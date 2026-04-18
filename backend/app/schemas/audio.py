from pydantic import BaseModel


class AudioRead(BaseModel):
    id: int
    meeting_id: int
    filename: str
    original_filename: str
    file_path: str
    file_size: int
    duration_seconds: int | None = None
    status: str
    transcript_text: str | None = None

    class Config:
        from_attributes = True


class AudioSegmentRead(BaseModel):
    id: int
    audio_id: int
    segment_index: int
    start_seconds: float
    end_seconds: float
    text: str
    chunk_file_path: str | None = None

    class Config:
        from_attributes = True
