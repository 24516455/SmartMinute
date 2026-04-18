from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session

from app.deps import get_current_active_user, get_db
from app.models.permission import Permission
from app.schemas.permission import PermissionCreate, PermissionRead

router = APIRouter(tags=["permissions"])


@router.get("/permissions", response_model=list[PermissionRead])
def list_permissions(db: Session = Depends(get_db), _user=Depends(get_current_active_user)):
    return db.query(Permission).order_by(Permission.id.asc()).all()


@router.post("/permissions", response_model=PermissionRead)
def create_permission(payload: PermissionCreate, db: Session = Depends(get_db), _user=Depends(get_current_active_user)):
    permission = Permission(name=payload.name, description=payload.description)
    db.add(permission)
    db.commit()
    db.refresh(permission)
    return permission


@router.put("/permissions/{permission_id}", response_model=PermissionRead)
def update_permission(permission_id: int, payload: PermissionCreate, db: Session = Depends(get_db), _user=Depends(get_current_active_user)):
    permission = db.query(Permission).filter(Permission.id == permission_id).first()
    if permission is None:
        raise HTTPException(status_code=404, detail="Permission not found")
    permission.name = payload.name
    permission.description = payload.description
    db.commit()
    db.refresh(permission)
    return permission


@router.delete("/permissions/{permission_id}")
def delete_permission(permission_id: int, db: Session = Depends(get_db), _user=Depends(get_current_active_user)):
    permission = db.query(Permission).filter(Permission.id == permission_id).first()
    if permission is None:
        raise HTTPException(status_code=404, detail="Permission not found")
    db.delete(permission)
    db.commit()
    return {"ok": True}
