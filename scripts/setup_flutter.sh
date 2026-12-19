#!/bin/bash
set -e

echo "Setting up BioShield-AI Flutter project..."

if ! command -v flutter &> /dev/null; then
    echo "Flutter is not installed. Please install Flutter 3.16+ from https://flutter.dev"
    exit 1
fi

flutter --version

echo "Installing dependencies..."
flutter pub get

echo "Running code generation..."
flutter pub run build_runner build --delete-conflicting-outputs

echo "Running tests..."
flutter test

echo "Setup complete!"
