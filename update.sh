#!/bin/bash
set -e

echo "Updating Homebrew and opencode..."

# We run the update inside a temporary container to avoid mutating the running state
# but since the requirement is to update "in image", we should rebuild.
# To make a build-time update script, we could add it to Dockerfile.
# But for a standalone update script as requested:

docker build --no-cache -t opencode-docker:latest .

echo "Restarting docker compose with the new image..."
docker compose up -d

echo "Update complete!"
