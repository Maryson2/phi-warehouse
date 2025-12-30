"""Tenant isolation utilities."""

from uuid import UUID

from pydantic import BaseModel


class TenantContext(BaseModel):
    """Tenant context for request isolation."""

    tenant_id: UUID
    user_id: UUID | None = None
    site_id: UUID | None = None

    class Config:
        frozen = True
