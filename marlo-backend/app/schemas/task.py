from datetime import datetime
from enum import StrEnum

from pydantic import BaseModel, Field


class TaskStatusEnum(StrEnum):
    pending = "pending"
    in_progress = "in_progress"
    done = "done"
    overdue = "overdue"


# ==================== TASK ====================


class TaskCreate(BaseModel):
    title: str = Field(..., min_length=1, max_length=255)
    description: str | None = None
    due_date: datetime


class TaskUpdate(BaseModel):
    title: str | None = Field(None, min_length=1, max_length=255)
    description: str | None = None
    due_date: datetime | None = None
    status: TaskStatusEnum | None = None


class TaskResponse(BaseModel):
    id: int
    title: str
    description: str | None = None
    creator_id: int
    due_date: datetime
    status: TaskStatusEnum
    created_at: datetime
    updated_at: datetime | None = None

    class Config:
        from_attributes = True


class TaskDetailResponse(TaskResponse):
    assignments: list["TaskAssignmentResponse"] = []


# ==================== TASK ASSIGNMENT ====================


class TaskAssignmentCreate(BaseModel):
    task_id: int
    student_ids: list[int] = Field(..., min_length=1)


class TaskAssignmentUpdate(BaseModel):
    status: TaskStatusEnum | None = None
    feedback: str | None = None


class TaskAssignmentResponse(BaseModel):
    id: int
    task_id: int
    student_id: int
    status: TaskStatusEnum
    completed_at: datetime | None = None
    feedback: str | None = None
    created_at: datetime
    updated_at: datetime | None = None

    class Config:
        from_attributes = True


class TaskAssignmentDetailResponse(TaskAssignmentResponse):
    task: TaskResponse
    student: "StudentMinResponse"


# ==================== KPI TEMPLATE ====================


class KPITemplateCreate(BaseModel):
    name: str = Field(..., min_length=1, max_length=255)
    description: str | None = None
    weight: float = Field(..., gt=0, le=100)
    max_value: float = Field(100.0, gt=0)


class KPITemplateUpdate(BaseModel):
    name: str | None = Field(None, min_length=1, max_length=255)
    description: str | None = None
    weight: float | None = Field(None, gt=0, le=100)
    max_value: float | None = Field(None, gt=0)


class KPITemplateResponse(BaseModel):
    id: int
    name: str
    description: str | None
    weight: float
    max_value: float
    created_by: int
    created_at: datetime

    class Config:
        from_attributes = True


# ==================== STUDENT KPI VALUE ====================


class StudentKPIValueCreate(BaseModel):
    student_id: int
    template_id: int
    value: float = Field(..., ge=0)


class StudentKPIValueUpdate(BaseModel):
    value: float = Field(..., ge=0)


class StudentKPIValueResponse(BaseModel):
    id: int
    student_id: int
    template_id: int
    value: float
    calculated_at: datetime
    updated_at: datetime | None = None

    class Config:
        from_attributes = True


class StudentKPIDetailResponse(StudentKPIValueResponse):
    template: KPITemplateResponse


# ==================== STUDENT PERFORMANCE & RANKING ====================


class StudentPerformanceResponse(BaseModel):
    id: int
    student_id: int
    performance_score: float
    tasks_completed: int
    tasks_on_time: int
    tasks_total: int
    calculated_at: datetime
    updated_at: datetime | None = None

    class Config:
        from_attributes = True


class StudentRankingResponse(BaseModel):
    student_id: int
    full_name: str
    email: str
    performance_score: float
    rank: int
    tasks_completed: int
    tasks_on_time: int
    tasks_total: int


# ==================== TIMELINE ====================


class TimelineEventResponse(BaseModel):
    id: int
    user_id: int
    event_type: str
    description: str | None
    event_meta: dict
    created_at: datetime

    class Config:
        from_attributes = True


# ==================== HELPER SCHEMAS ====================


class StudentMinResponse(BaseModel):
    id: int
    full_name: str
    email: str

    class Config:
        from_attributes = True


class StudentTasksResponse(BaseModel):
    id: int
    title: str
    description: str | None
    creator_id: int
    due_date: datetime
    status: TaskStatusEnum
    assignment: TaskAssignmentResponse | None = None


# Update forward references
TaskDetailResponse.model_rebuild()
TaskAssignmentDetailResponse.model_rebuild()
StudentKPIDetailResponse.model_rebuild()
