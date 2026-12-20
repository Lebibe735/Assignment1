
# Use a lightweight, version-pinned Python base image.
FROM python:3.12-slim

# Set the application working directory.
WORKDIR /app

# Disable bytecode files and enable immediate log output.
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Copy dependencies separately to improve Docker build cache reuse.
COPY requirements.txt .

# Install only the required Python dependencies without keeping pip cache.
RUN pip install --no-cache-dir -r requirements.txt

# Create a non-root user with fixed numeric UID and GID.
RUN groupadd --gid 10001 app \
    && useradd --uid 10001 --gid 10001 --no-create-home --shell /usr/sbin/nologin app

# Give the application files to the non-root user.
COPY --chown=10001:10001 app/ ./app/

# Run the service without root privileges.
USER 10001:10001

# Document the port used by the FastAPI application.
EXPOSE 8000

# Use exec-form CMD so the application receives termination signals directly.
CMD ["python", "-m", "uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
