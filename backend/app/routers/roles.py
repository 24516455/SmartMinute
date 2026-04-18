from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session

from app.deps import get_current_active_user, get_db, require_permissions
from app.models.role import Role, role_permissions
from app.models.permission import Permission
from app.schemas.role import RoleCreate, RoleRead
from app.schemas.role_permission import RolePermissionUpdate

router = APIRouter(tags=["roles"])


@router.get("/roles", response_model=list[RoleRead])
def list_roles(db: Session = Depends(get_db), _user=Depends(get_current_active_user)):
    return db.query(Role).order_by(Role.id.asc()).all()


@router.post("/roles", response_model=RoleRead, dependencies=[Depends(require_permissions("user:manage"))])
def create_role(payload: RoleCreate, db: Session = Depends(get_db)):
    role = Role(name=payload.name, description=payload.description)
    db.add(role)
    db.commit()
    db.refresh(role)
    return role


@router.put("/roles/{role_id}", response_model=RoleRead, dependencies=[Depends(require_permissions("user:manage"))])
def update_role(role_id: int, payload: RoleCreate, db: Session = Depends(get_db)):
    role = db.query(Role).filter(Role.id == role_id).first()
    if role is None:
        raise HTTPException(status_code=404, detail="Role not found")
    role.name = payload.name
    role.description = payload.description
    db.commit()
    db.refresh(role)
    return role


@router.delete("/roles/{role_id}", dependencies=[Depends(require_permissions("user:manage"))])
def delete_role(role_id: int, db: Session = Depends(get_db)):
    role = db.query(Role).filter(Role.id == role_id).first()
    if role is None:
        raise HTTPException(status_code=404, detail="Role not found")
    db.delete(role)
    db.commit()
    return {"ok": True}


@router.put("/roles/{role_id}/permissions", response_model=RoleRead, dependencies=[Depends(require_permissions("user:manage"))])
def update_role_permissions(role_id: int, payload: RolePermissionUpdate, db: Session = Depends(get_db)):
    role = db.query(Role).filter(Role.id == role_id).first()
    if role is None:
        raise HTTPException(status_code=404, detail="Role not found")
    permissions = db.query(Permission).filter(Permission.id.in_(payload.permission_ids)).all()
    role.permissions = permissions
    db.commit()
    db.refresh(role)
    return role
