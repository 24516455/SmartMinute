from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy.orm import Session

from app.core.security import hash_password
from app.deps import get_current_active_user, get_db, require_permissions
from app.models.role import Role
from app.models.user import User
from app.schemas.user import UserCreate, UserRead, UserUpdate
from app.schemas.user_role import UserRoleUpdate

router = APIRouter(tags=["users"])


def to_user_read(user: User) -> UserRead:
    roles = [role.name for role in getattr(user, "roles", [])]
    permissions = sorted({permission.name for role in getattr(user, "roles", []) for permission in getattr(role, "permissions", [])})
    return UserRead(
        id=user.id,
        username=user.username,
        full_name=user.full_name,
        email=user.email,
        is_active=user.is_active,
        roles=roles,
        permissions=permissions,
    )


@router.get("/users/me", response_model=UserRead)
def read_current_user(current_user: User = Depends(get_current_active_user)):
    return to_user_read(current_user)


@router.get("/users", response_model=list[UserRead], dependencies=[Depends(require_permissions("user:manage"))])
def list_users(db: Session = Depends(get_db)):
    users = db.query(User).order_by(User.id.asc()).all()
    return [to_user_read(user) for user in users]


@router.post("/users", response_model=UserRead, dependencies=[Depends(require_permissions("user:manage"))])
def create_user(payload: UserCreate, db: Session = Depends(get_db)):
    user = User(
        username=payload.username,
        full_name=payload.full_name,
        email=payload.email,
        hashed_password=hash_password(payload.password),
        is_active=payload.is_active,
    )
    db.add(user)
    db.commit()
    db.refresh(user)
    return to_user_read(user)


@router.put("/users/{user_id}", response_model=UserRead, dependencies=[Depends(require_permissions("user:manage"))])
def update_user(user_id: int, payload: UserUpdate, db: Session = Depends(get_db)):
    user = db.query(User).filter(User.id == user_id).first()
    if user is None:
        raise HTTPException(status_code=404, detail="User not found")
    for field, value in payload.model_dump(exclude_unset=True).items():
        if field == "password" and value:
            user.hashed_password = hash_password(value)
        elif field == "password":
            continue
        else:
            setattr(user, field, value)
    db.commit()
    db.refresh(user)
    return to_user_read(user)


@router.delete("/users/{user_id}", dependencies=[Depends(require_permissions("user:manage"))])
def delete_user(user_id: int, db: Session = Depends(get_db)):
    user = db.query(User).filter(User.id == user_id).first()
    if user is None:
        raise HTTPException(status_code=404, detail="User not found")
    db.delete(user)
    db.commit()
    return {"ok": True}


@router.put("/users/{user_id}/roles", response_model=UserRead, dependencies=[Depends(require_permissions("user:manage"))])
def update_user_roles(user_id: int, payload: UserRoleUpdate, db: Session = Depends(get_db)):
    user = db.query(User).filter(User.id == user_id).first()
    if user is None:
        raise HTTPException(status_code=404, detail="User not found")
    roles = db.query(Role).filter(Role.id.in_(payload.role_ids)).all()
    user.roles = roles
    db.commit()
    db.refresh(user)
    return to_user_read(user)
