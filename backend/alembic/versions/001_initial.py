"""initial migration

Revision ID: 001
Revises:
Create Date: 2024-01-01 00:00:00.000000
"""
from typing import Sequence, Union
from alembic import op
import sqlalchemy as sa

revision: str = '001'
down_revision: Union[str, None] = None
branch_labels: Union[str, Sequence[str], None] = None
depends_on: Union[str, Sequence[str], None] = None

def upgrade() -> None:
    op.create_table('users', sa.Column('id', sa.Integer(), nullable=False), sa.Column('email', sa.String(length=255), nullable=False), sa.Column('hashed_password', sa.String(length=255), nullable=False), sa.Column('full_name', sa.String(length=255), nullable=True), sa.Column('role', sa.Enum('WORKER', 'OWNER', 'VET', 'GOV_AUTHORITY', name='userrole'), nullable=False), sa.Column('is_active', sa.Boolean(), nullable=True), sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=True), sa.Column('updated_at', sa.DateTime(timezone=True), nullable=True), sa.PrimaryKeyConstraint('id'), sa.UniqueConstraint('email'))
    op.create_table('farms', sa.Column('id', sa.Integer(), nullable=False), sa.Column('name', sa.String(length=255), nullable=False), sa.Column('location', sa.String(length=255), nullable=True), sa.Column('owner_id', sa.Integer(), nullable=False), sa.Column('is_active', sa.Boolean(), nullable=True), sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=True), sa.Column('updated_at', sa.DateTime(timezone=True), nullable=True), sa.ForeignKeyConstraint(['owner_id'], ['users.id'], ), sa.PrimaryKeyConstraint('id'))
    op.create_table('sheds_flocks', sa.Column('id', sa.Integer(), nullable=False), sa.Column('name', sa.String(length=255), nullable=False), sa.Column('farm_id', sa.Integer(), nullable=False), sa.Column('capacity', sa.Integer(), nullable=False), sa.Column('current_count', sa.Integer(), nullable=True), sa.Column('bird_type', sa.String(length=100), nullable=True), sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=True), sa.Column('updated_at', sa.DateTime(timezone=True), nullable=True), sa.ForeignKeyConstraint(['farm_id'], ['farms.id'], ), sa.PrimaryKeyConstraint('id'))
    op.create_table('logs', sa.Column('id', sa.Integer(), nullable=False), sa.Column('shed_id', sa.Integer(), nullable=False), sa.Column('submitted_by', sa.Integer(), nullable=False), sa.Column('log_type', sa.String(length=50), nullable=False), sa.Column('data', sa.JSON(), nullable=False), sa.Column('timestamp', sa.DateTime(timezone=True), nullable=False), sa.Column('idempotency_key', sa.String(length=255), nullable=True), sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=True), sa.ForeignKeyConstraint(['shed_id'], ['sheds_flocks.id'], ), sa.ForeignKeyConstraint(['submitted_by'], ['users.id'], ), sa.PrimaryKeyConstraint('id'), sa.UniqueConstraint('idempotency_key', name='uq_log_idempotency_key'))
    op.create_table('movement_events', sa.Column('id', sa.Integer(), nullable=False), sa.Column('source_shed_id', sa.Integer(), nullable=False), sa.Column('destination_farm_id', sa.Integer(), nullable=False), sa.Column('destination_shed_id', sa.Integer(), nullable=True), sa.Column('vehicle_registration', sa.String(length=50), nullable=True), sa.Column('purpose', sa.String(length=255), nullable=True), sa.Column('timestamp', sa.DateTime(timezone=True), nullable=False), sa.Column('location', sa.String(length=255), nullable=True), sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=True), sa.ForeignKeyConstraint(['destination_farm_id'], ['farms.id'], ), sa.ForeignKeyConstraint(['destination_shed_id'], ['sheds_flocks.id'], ), sa.ForeignKeyConstraint(['source_shed_id'], ['sheds_flocks.id'], ), sa.PrimaryKeyConstraint('id'))
    op.create_table('risk_scores', sa.Column('id', sa.Integer(), nullable=False), sa.Column('shed_id', sa.Integer(), nullable=False), sa.Column('score', sa.Float(), nullable=False), sa.Column('factors', sa.JSON(), nullable=False), sa.Column('calculated_at', sa.DateTime(timezone=True), nullable=False), sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=True), sa.ForeignKeyConstraint(['shed_id'], ['sheds_flocks.id'], ), sa.PrimaryKeyConstraint('id'))
    op.create_table('quarantine_zones', sa.Column('id', sa.Integer(), nullable=False), sa.Column('farm_id', sa.Integer(), nullable=False), sa.Column('name', sa.String(length=255), nullable=False), sa.Column('boundary', sa.String(length=255), nullable=True), sa.Column('radius_meters', sa.Integer(), nullable=True), sa.Column('start_date', sa.DateTime(timezone=True), nullable=False), sa.Column('end_date', sa.DateTime(timezone=True), nullable=True), sa.Column('is_active', sa.Boolean(), nullable=True), sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=True), sa.Column('updated_at', sa.DateTime(timezone=True), nullable=True), sa.ForeignKeyConstraint(['farm_id'], ['farms.id'], ), sa.PrimaryKeyConstraint('id'))
    op.create_table('alerts', sa.Column('id', sa.Integer(), nullable=False), sa.Column('shed_id', sa.Integer(), nullable=False), sa.Column('alert_type', sa.String(length=50), nullable=False), sa.Column('severity', sa.Enum('LOW', 'MEDIUM', 'HIGH', 'CRITICAL', name='alertseverity'), nullable=False), sa.Column('message', sa.Text(), nullable=False), sa.Column('status', sa.Enum('OPEN', 'ACKNOWLEDGED', 'RESOLVED', 'CLOSED', name='alertstatus'), nullable=False), sa.Column('assigned_vet_id', sa.Integer(), nullable=True), sa.Column('created_at', sa.DateTime(timezone=True), server_default=sa.text('now()'), nullable=True), sa.Column('updated_at', sa.DateTime(timezone=True), nullable=True), sa.ForeignKeyConstraint(['assigned_vet_id'], ['users.id'], ), sa.ForeignKeyConstraint(['shed_id'], ['sheds_flocks.id'], ), sa.PrimaryKeyConstraint('id'))

def downgrade() -> None:
    op.drop_table('alerts')
    op.drop_table('quarantine_zones')
    op.drop_table('risk_scores')
    op.drop_table('movement_events')
    op.drop_table('logs')
    op.drop_table('sheds_flocks')
    op.drop_table('farms')
    op.drop_table('users')
