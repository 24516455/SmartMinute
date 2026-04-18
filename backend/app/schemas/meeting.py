from pydantic import BaseModel


class MeetingBase(BaseModel):
    title: str
    raw_notes: str | None = None
    summary: str | None = None


class MeetingCreate(MeetingBase):
    pass


class MeetingUpdate(BaseModel):
    title: str | None = None
    raw_notes: str | None = None
    summary: str | None = None


class MeetingRead(MeetingBase):
    id: int

    class Config:
        from_attributes = True
