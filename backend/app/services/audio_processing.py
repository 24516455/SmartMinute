from __future__ import annotations

from pathlib import Path

from pydub import AudioSegment

TARGET_SAMPLE_RATE = 16000
TARGET_CHANNELS = 1
CHUNK_DURATION_MS = 5 * 60 * 1000


def preprocess_audio(input_path: str, output_dir: str) -> list[str]:
    source = Path(input_path)
    out_dir = Path(output_dir)
    out_dir.mkdir(parents=True, exist_ok=True)

    audio = AudioSegment.from_file(source)
    audio = audio.set_channels(TARGET_CHANNELS).set_frame_rate(TARGET_SAMPLE_RATE)

    processed_path = out_dir / f"{source.stem}_processed.wav"
    audio.export(processed_path, format="wav")

    chunks: list[str] = []
    if len(audio) <= CHUNK_DURATION_MS:
        chunks.append(str(processed_path))
        return chunks

    for index, start in enumerate(range(0, len(audio), CHUNK_DURATION_MS), start=1):
        chunk = audio[start:start + CHUNK_DURATION_MS]
        chunk_path = out_dir / f"{source.stem}_chunk_{index:03d}.wav"
        chunk.export(chunk_path, format="wav")
        chunks.append(str(chunk_path))

    return chunks


def get_audio_duration_seconds(input_path: str) -> float:
    audio = AudioSegment.from_file(input_path)
    return len(audio) / 1000
