# Starter app image for the local dev workflow.
# Replace the base image and start command with your own stack.
FROM python:3.12-alpine

WORKDIR /app
COPY app/ ./app/

EXPOSE 8080
CMD ["python", "app/main.py"]
