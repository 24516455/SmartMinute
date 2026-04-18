from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session

from app.deps import get_current_active_user, get_db, require_permissions
from app.models.meeting import Meeting
from app.schemas.meeting import MeetingCreate, MeetingRead, MeetingUpdate

router = APIRouter(tags=["meetings"])


@router.get("/meetings", response_model=list[MeetingRead], dependencies=[Depends(get_current_active_user)])
def list_meetings(db: Session = Depends(get_db)):
    return db.query(Meeting).order_by(Meeting.id.desc()).all()


@router.post("/meetings", response_model=MeetingRead, dependencies=[Depends(require_permissions("meeting:create"))])
def create_meeting(payload: MeetingCreate, db: Session = Depends(get_db)):
    meeting = Meeting(title=payload.title, raw_notes=payload.raw_notes, summary=payload.summary)
    db.add(meeting)
    db.commit()
    db.refresh(meeting)
    return meeting


@router.get("/meetings/{meeting_id}", response_model=MeetingRead, dependencies=[Depends(get_current_active_user)])
def get_meeting(meeting_id: int, db: Session = Depends(get_db)):
    meeting = db.query(Meeting).filter(Meeting.id == meeting_id).first()
    if meeting is None:
        raise HTTPException(status_code=404, detail="Meeting not found")
    return meeting


@router.put("/meetings/{meeting_id}", response_model=MeetingRead, dependencies=[Depends(require_permissions("meeting:update"))])
def update_meeting(meeting_id: int, payload: MeetingUpdate, db: Session = Depends(get_db)):
    meeting = db.query(Meeting).filter(Meeting.id == meeting_id).first()
    if meeting is None:
        raise HTTPException(status_code=404, detail="Meeting not found")
    for field, value in payload.model_dump(exclude_unset=True).items():
        setattr(meeting, field, value)
    db.commit()
    db.refresh(meeting)
    return meeting


@router.delete("/meetings/{meeting_id}", dependencies=[Depends(require_permissions("meeting:delete"))])
def delete_meeting(meeting_id: int, db: Session = Depends(get_db)):
    meeting = db.query(Meeting).filter(Meeting.id == meeting_id).first()
    if meeting is None:
        raise HTTPException(status_code=404, detail="Meeting not found")
    db.delete(meeting)
    db.commit()
    return {"ok": True}
