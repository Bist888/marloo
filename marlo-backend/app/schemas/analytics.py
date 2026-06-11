from datetime import datetime
from enum import StrEnum

from pydantic import BaseModel, Field


class AttendanceStatusEnum(StrEnum):
    present = "present"
    absent = "absent"
    late = "late"
    excused = "excused"


class AttendanceCreate(BaseModel):
    student_id: int
    date: datetime
    status: AttendanceStatusEnum = AttendanceStatusEnum.present
    notes: str | None = None


class AttendanceUpdate(BaseModel):
    status: AttendanceStatusEnum | None = None
    notes: str | None = None


class AttendanceResponse(BaseModel):
    id: int
    student_id: int
    date: datetime
    status: AttendanceStatusEnum
    notes: str | None = None
    marked_by: int | None = None
    created_at: datetime
    updated_at: datetime | None = None

    class Config:
        from_attributes = True


class AttendanceDetailResponse(AttendanceResponse):
    student_name: str | None = None


# ==================== FEEDBACK ====================


class FeedbackTypeEnum(StrEnum):
    general = "general"
    task = "task"
    performance = "performance"


class FeedbackCreate(BaseModel):
    student_id: int
    content: str = Field(..., min_length=1, max_length=2000)
    score: float | None = Field(None, ge=0, le=100)
    task_id: int | None = None
    feedback_type: FeedbackTypeEnum = FeedbackTypeEnum.general


class FeedbackUpdate(BaseModel):
    content: str | None = Field(None, min_length=1, max_length=2000)
    score: float | None = Field(None, ge=0, le=100)


class FeedbackResponse(BaseModel):
    id: int
    student_id: int
    author_id: int
    task_id: int | None
    content: str
    score: float | None
    feedback_type: str
    created_at: datetime
    updated_at: datetime | None = None

    class Config:
        from_attributes = True


class FeedbackDetailResponse(FeedbackResponse):
    student_name: str | None = None
    author_name: str | None = None
    task_title: str | None = None
