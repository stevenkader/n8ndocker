FROM docker.n8n.io/n8nio/n8n:latest

USER root
# Add ffmpeg (works for alpine or debian bases)
RUN if command -v apk >/dev/null 2>&1; then \
      apk add --no-cache ffmpeg; \
    elif command -v apt-get >/dev/null 2>&1; then \
      apt-get update && apt-get install -y --no-install-recommends ffmpeg fonts-dejavu && rm -rf /var/lib/apt/lists/*; \
    else \
      echo "Unsupported base image" && exit 1; \
    fi
USER node
