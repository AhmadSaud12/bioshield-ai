#!/bin/bash
set -e

echo "Starting BioShield-AI development environment..."

if [ ! -f .env ]; then
    echo "Creating .env from .env.example..."
    cp .env.example .env
fi

docker-compose up -d postgres redis

echo "Waiting for PostgreSQL to be ready..."
until docker exec bioshield-postgres pg_isready -U bioshield > /dev/null 2>&1; do
    sleep 2
done

echo "Starting all services..."
docker-compose up -d

echo "All services started!"
echo "Backend: http://localhost:8000"
echo "Adminer: http://localhost:8080"
echo "ML Worker: http://localhost:8001"
echo "PostgreSQL: localhost:5432"
echo "Redis: localhost:6379"
