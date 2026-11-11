import re
import uuid
from datetime import datetime

from sqlalchemy import DateTime
from sqlalchemy.orm import declared_attr
from sqlmodel import Field, MetaData, SQLModel, func

from src.core.config.settings import get_settings

settings = get_settings()


class BaseModel(SQLModel):
    metadata = MetaData(schema=settings.POSTGRES_SCHEMA)

    id: uuid.UUID = Field(
        default_factory=uuid.uuid7, primary_key=True, index=True, unique=True
    )

    @declared_attr
    def __tablename__(cls) -> str:
        cls_name_split = re.findall(r"[A-Z](?:[a-z]+)?", cls.__name__)
        return "_".join(cls_name_split[:-1]).lower()


class BaseModelWithCreatedAt(BaseModel):
    created_at: datetime = Field(
        sa_type=DateTime(timezone=True),
        sa_column_kwargs={"server_default": func.now()},
    )
