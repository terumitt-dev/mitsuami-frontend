# 開発用
# Node.js 26.15.0 以前は JSON.parse の脆弱性 (CVE-2026-143945) があるため、修正版に固定する
FROM node:26.15.1-bookworm-slim

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .

EXPOSE 5173
CMD ["npm", "run", "dev", "--", "--host"]
