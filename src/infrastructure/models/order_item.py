from decimal import Decimal
from uuid import UUID

from sqlmodel import Field

from src.infrastructure.models.base import BaseModelWithCreatedAt


class OrderItemModel(BaseModelWithCreatedAt, table=True):
    order_id: UUID = Field(foreign_key="order.id", index=True)
    product_id: UUID = Field(index=True)
    quantity: int = Field(default=1, nullable=False)
    price: Decimal = Field(default=0.0, nullable=False)
