FROM python:3.12-alpine

COPY . /app

# Run Python HTTP server. We use a small shell script to grab the $PORT environment variable
# If not set, it defaults to 8080.
CMD sh -c 'cd /app && python -m http.server ${PORT:-8080}'
