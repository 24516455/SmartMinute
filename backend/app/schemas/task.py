from pydantic import BaseModel


class TaskBase(BaseModel):
    meeting_id: int
    title: str
    assignee: str | None = None
    due_date: str | None = None
    status: str = "todo"
    notes: str | None = None


class TaskCreate(TaskBase):
    pass


class TaskUpdate(BaseModel):
    meeting_id: int | None = None
    title: str | None = None
    assignee: str | None = None
    due_date: str | None = None
    status: str | None = None
    notes: str | None = None


class TaskRead(TaskBase):
    id: int

    class Config:
        from_attributes = True
