from datetime import datetime
from enum import StrEnum

from pydantic import BaseModel, EmailStr


class RoleEnum(StrEnum):
    admin = "admin"
    manager = "manager"
    student = "student"


# Регистрация
class UserCreate(BaseModel):
    full_name: str
    email: EmailStr
    password: str
    role: RoleEnum = RoleEnum.student


# Логин
class UserLogin(BaseModel):
    email: EmailStr
    password: str


# Ответ (без пароля)
class UserResponse(BaseModel):
    id: int
    full_name: str
    email: EmailStr
    role: RoleEnum
    is_active: bool
    created_at: datetime

    class Config:
        from_attributes = True


# Токены
class Token(BaseModel):
    access_token: str
    refresh_token: str
    token_type: str = "bearer"


class TokenData(BaseModel):
    user_id: int | None = None
    role: RoleEnum | None = None


class RefreshRequest(BaseModel):
    refresh_token: str


class PasswordChange(BaseModel):
    old_password: str
    new_password: str


class RoleUpdate(BaseModel):
    role: RoleEnum
