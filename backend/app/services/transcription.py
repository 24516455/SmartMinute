from __future__ import annotations

import re
from pathlib import Path

try:
    from faster_whisper import WhisperModel
except Exception:  # pragma: no cover
    WhisperModel = None

_model = None

SENTENCE_SPLIT_RE = re.compile(r'(?<=[。！？!?\.])\s*')


def get_model():
    global _model
    if _model is None:
        if WhisperModel is None:
            raise RuntimeError('faster-whisper is not installed')
        _model = WhisperModel('base', device='cpu', compute_type='int8')
    return _model


def _split_sentences(text: str) -> list[str]:
    parts = [part.strip() for part in SENTENCE_SPLIT_RE.split(text) if part.strip()]
    return parts or ([text.strip()] if text.strip() else [])


def transcribe_audio_chunks(chunk_paths: list[str]) -> tuple[str, list[dict]]:
    if not chunk_paths:
        return '', []

    try:
        model = get_model()
    except Exception:
        transcript_parts = []
        segments: list[dict] = []
        for index, chunk_path in enumerate(chunk_paths, start=1):
            name = Path(chunk_path).name
            text = f'[Chunk {index}] {name}: transcription pending'
            transcript_parts.append(text)
            segments.append({
                'segment_index': index,
                'start_seconds': float((index - 1) * 300),
                'end_seconds': float(index * 300),
                'text': text,
            })
        return '\n'.join(transcript_parts), segments

    transcript_parts: list[str] = []
    segments_payload: list[dict] = []
    segment_index = 1

    for chunk_path in chunk_paths:
        chunk_segments, _info = model.transcribe(chunk_path, beam_size=5, vad_filter=True)
        raw_segments = list(chunk_segments)
        if not raw_segments:
            continue

        chunk_text = ''.join(segment.text for segment in raw_segments).strip()
        if not chunk_text:
            continue

        chunk_start = float(raw_segments[0].start or 0.0)
        chunk_end = float(raw_segments[-1].end or chunk_start)
        if chunk_end <= chunk_start:
            chunk_end = chunk_start + 1.0
        chunk_duration = max(chunk_end - chunk_start, 1e-6)

        sentences = _split_sentences(chunk_text)
        if len(sentences) == 1:
            transcript_parts.append(f'[Chunk {segment_index}] {Path(chunk_path).name}: {chunk_text}')
            segments_payload.append({
                'segment_index': segment_index,
                'start_seconds': chunk_start,
                'end_seconds': chunk_end,
                'text': chunk_text,
            })
            segment_index += 1
            continue

        avg_sentence_duration = chunk_duration / len(sentences)
        for sentence_index, sentence in enumerate(sentences, start=1):
            start_seconds = chunk_start + (sentence_index - 1) * avg_sentence_duration
            end_seconds = chunk_start + sentence_index * avg_sentence_duration
            transcript_parts.append(f'[Chunk {segment_index}] {Path(chunk_path).name}: {sentence}')
            segments_payload.append({
                'segment_index': segment_index,
                'start_seconds': start_seconds,
                'end_seconds': end_seconds,
                'text': sentence,
            })
            segment_index += 1

    return '\n'.join(transcript_parts), segments_payload
