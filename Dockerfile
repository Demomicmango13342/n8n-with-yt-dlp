FROM n8nio/n8n:latest

USER root

# Install system packages needed for yt-dlp and ffmpeg
RUN apt-get update && \
    apt-get install -y ffmpeg curl python3 python3-pip && \
    pip3 install --no-cache-dir yt-dlp && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

USER node
