#!/usr/bin/env python3
"""Seed demo data for BioShield-AI backend."""

import os
import sys
import asyncio
from pathlib import Path
from datetime import datetime, timedelta
import random

sys.path.append(str(Path(__file__).resolve().parent.parent))

try:
    from sqlalchemy.ext.asyncio import create_async_engine, AsyncSession, async_sessionmaker
    from sqlalchemy import select, insert
    from sqlalchemy.orm import DeclarativeBase

    class Base(DeclarativeBase):
        pass

    class User(Base):
        __tablename__ = "users"
        __table_args__ = {"extend_existing": True}

    class Facility(Base):
        __tablename__ = "facilities"
        __table_args__ = {"extend_existing": True}

    class Assessment(Base):
        __tablename__ = "assessments"
        __table_args__ = {"extend_existing": True}

    class RiskScore(Base):
        __tablename__ = "risk_scores"
        __table_args__ = {"extend_existing": True}

    class AuditLog(Base):
        __tablename__ = "audit_logs"
        __table_args__ = {"extend_existing": True}

except ImportError:
    print("SQLAlchemy not installed. Install backend requirements first.")
    sys.exit(1)

DATABASE_URL = os.getenv(
    "DATABASE_URL",
    "postgresql+asyncpg://bioshield:bioshield@localhost:5432/bioshield",
)


def get_password_hash(password: str) -> str:
    import hashlib
    return hashlib.sha256(password.encode()).hexdigest()


async def seed_data():
    engine = create_async_engine(DATABASE_URL, echo=True)
    async_session = async_sessionmaker(engine, class_=AsyncSession, expire_on_commit=False)

    async with async_session() as session:
        admin = User(
            email="admin@bioshield.ai",
            hashed_password=get_password_hash("admin123"),
            full_name="Admin User",
            role="admin",
            is_active=True,
        )
        session.add(admin)

        facilities = []
        for i in range(5):
            facility = Facility(
                name=f"BioLab {i + 1}",
                location=f"Building {i + 1}, Sector {random.choice(['A', 'B', 'C'])}",
                bio_safety_level=random.choice([2, 3, 4]),
                contact_email=f"lab{i + 1}@bioshield.ai",
                is_active=True,
            )
            session.add(facility)
            facilities.append(facility)

        await session.flush()

        for i in range(20):
            assessment = Assessment(
                facility_id=random.choice(facilities).id,
                assessor_id=admin.id,
                assessment_type=random.choice(["routine", "incident", "audit"]),
                status=random.choice(["completed", "pending", "in_progress"]),
                score=random.uniform(60, 100),
                notes=f"Demo assessment {i + 1}",
                completed_at=datetime.utcnow() - timedelta(days=random.randint(1, 30)),
            )
            session.add(assessment)

        await session.flush()

        assessments = (await session.execute(select(Assessment))).scalars().all()
        for assessment in assessments:
            risk = RiskScore(
                assessment_id=assessment.id,
                overall_score=random.uniform(0, 1),
                category_scores={
                    "containment": random.uniform(0, 1),
                    "ppe": random.uniform(0, 1),
                    "training": random.uniform(0, 1),
                },
                model_version="v1.0.0",
                computed_at=datetime.utcnow(),
            )
            session.add(risk)

        users = [admin]
        for i in range(50):
            log = AuditLog(
                actor_id=random.choice(users).id,
                action=random.choice(["login", "assessment_create", "report_view", "config_update"]),
                resource_type=random.choice(["assessment", "facility", "user"]),
                resource_id=random.randint(1, 20),
                ip_address="192.168.1.100",
                user_agent="demo-client",
                metadata={"demo": True},
            )
            session.add(log)

        await session.commit()
        print("Demo data seeded successfully!")


if __name__ == "__main__":
    asyncio.run(seed_data())
