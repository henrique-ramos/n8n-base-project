import os
from functools import lru_cache
from typing import ClassVar

from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    ENVIROMENT: ClassVar[str] = os.getenv("ENVIROMENT", "production")

    model_config = SettingsConfigDict(
        env_file=".env.test" if ENVIROMENT == "test" else ".env",
        env_file_encoding="utf-8",
        case_sensitive=True,
        extra="ignore",
        populate_by_name=True,
    )

    POSTGRES_SCHEMA: str = ""
    DATABASE_URL: str = ""


@lru_cache()
def get_settings() -> Settings:
    return Settings()
