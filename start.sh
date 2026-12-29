#!/bin/sh
cd "$(dirname "$0")" || { echo "Can't find directory."; exit 1; }

HOST="0.0.0.0"
PORT="5000"

echo "Installing dependencies..."
poetry install --with lgpio
echo "Starting server on ${HOST}:${PORT}..."
poetry run flask run --host "${HOST}" --port "${PORT}"
