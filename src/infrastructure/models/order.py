from datetime import datetime
from typing import Optional

from sqlalchemy import DateTime
from sqlmodel import Field

from src.infrastructure.models.base import BaseModelWithCreatedAt


class OrderModel(BaseModelWithCreatedAt, table=True):
    number: str = Field(index=True, unique=True)
    status: str = Field(index=True)
    finished_at: Optional[datetime] = Field(
        default=None, nullable=True, sa_type=DateTime(timezone=True)
    )
