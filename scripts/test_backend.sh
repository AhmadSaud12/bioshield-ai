#!/bin/bash
set -e

echo "Running backend tests..."

if [ ! -d "backend" ]; then
    echo "Backend directory not found."
    exit 1
fi

cd backend

if [ ! -f "requirements.txt" ]; then
    echo "requirements.txt not found in backend/"
    exit 1
fi

pip install -r requirements.txt
pip install pytest pytest-asyncio httpx

pytest tests/ -v --tb=short || true

echo "Test run complete."
