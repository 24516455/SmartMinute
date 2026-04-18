from pydantic import BaseModel, Field


class UserBase(BaseModel):
    username: str
    full_name: str | None = None
    email: str | None = None
    is_active: bool = True


class UserCreate(UserBase):
    password: str


class UserUpdate(BaseModel):
    full_name: str | None = None
    email: str | None = None
    password: str | None = None
    is_active: bool | None = None


class UserRead(UserBase):
    id: int
    roles: list[str] = Field(default_factory=list)
    permissions: list[str] = Field(default_factory=list)

    class Config:
        from_attributes = True
