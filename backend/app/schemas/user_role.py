from pydantic import BaseModel


class UserRoleUpdate(BaseModel):
    role_ids: list[int]
