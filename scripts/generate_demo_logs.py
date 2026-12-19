#!/usr/bin/env python3
"""Generate synthetic audit logs for demo purposes."""

import os
import sys
import random
from pathlib import Path
from datetime import datetime, timedelta

sys.path.append(str(Path(__file__).resolve().parent.parent))

try:
    from sqlalchemy.ext.asyncio import create_async_engine, AsyncSession, async_sessionmaker
    from sqlalchemy import select
except ImportError:
    print("SQLAlchemy not installed. Install backend requirements first.")
    sys.exit(1)

DATABASE_URL = os.getenv(
    "DATABASE_URL",
    "postgresql+asyncpg://bioshield:bioshield@localhost:5432/bioshield",
)

ACTIONS = [
    "login",
    "logout",
    "assessment_create",
    "assessment_update",
    "assessment_view",
    "report_generate",
    "config_update",
    "user_create",
    "facility_update",
]


async def generate_logs():
    engine = create_async_engine(DATABASE_URL, echo=True)
    async_session = async_sessionmaker(engine, class_=AsyncSession, expire_on_commit=False)

    async with async_session() as session:
        result = await session.execute(select(User))
        users = result.scalars().all()
        if not users:
            print("No users found. Run seed_demo_data.py first.")
            return

        for _ in range(100):
            log = AuditLog(
                actor_id=random.choice(users).id,
                action=random.choice(ACTIONS),
                resource_type=random.choice(["assessment", "facility", "user", "report"]),
                resource_id=random.randint(1, 20),
                ip_address=f"10.0.{random.randint(0, 255)}.{random.randint(1, 254)}",
                user_agent="bioshield-demo-client/1.0",
                metadata={
                    "demo": True,
                    "session_id": f"sess-{random.randint(1000, 9999)}",
                },
            )
            session.add(log)

        await session.commit()
        print("Generated 100 synthetic audit logs.")


if __name__ == "__main__":
    import asyncio
    asyncio.run(generate_logs())
