from pydantic import BaseModel


class RolePermissionUpdate(BaseModel):
    permission_ids: list[int]
