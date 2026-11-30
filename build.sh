#!/usr/bin/env bash
# Exit immediately if a command exits with a non-zero status
set -o errexit

# Install required packages
pip install -r requirements.txt

# Collect static files for WhiteNoise
python manage.py collectstatic --noinput

# Apply any pending database migrations
python manage.py migrate
