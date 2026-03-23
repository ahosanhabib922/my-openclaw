FROM node:24-slim

RUN npm install -g openclaw@latest

RUN mkdir -p /data/.openclaw /data/workspace

EXPOSE 8080

CMD ["openclaw", "gateway", "start", "--port", "8080"]
