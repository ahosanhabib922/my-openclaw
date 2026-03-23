FROM node:24-slim

RUN apt-get update && apt-get install -y git curl && rm -rf /var/lib/apt/lists/*

RUN npm install -g openclaw@latest

ENV OPENCLAW_STATE_DIR=/data/.openclaw
ENV OPENCLAW_WORKSPACE_DIR=/data/workspace

RUN mkdir -p /data/.openclaw /data/workspace

EXPOSE 8080

CMD ["openclaw", "gateway", "start", "--port", "8080"]
