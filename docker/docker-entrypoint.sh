#!/bin/bash
set -e
# Run migrations
python manage.py migrate

# Create cache table if doesn't already exist
python manage.py createcachetable
# Clear the cache, to prevent imagekit missing cache files issues
python manage.py clear_imagekit_cache

# Start Gunicorn
exec gunicorn --bind 0.0.0.0:8000 --workers 3 paingouin.wsgi:application
