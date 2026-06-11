from datetime import datetime

from pydantic import BaseModel


class SubmissionResponse(BaseModel):
    id: int
    student_id: int
    original_filename: str
    content_type: str | None
    file_size: int
    description: str | None
    task_id: int | None
    created_at: datetime

    class Config:
        from_attributes = True
