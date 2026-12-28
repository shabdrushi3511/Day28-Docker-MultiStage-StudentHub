# Stage 1: Build the website
FROM node:22-alpine AS builder

WORKDIR /app

COPY src/ ./src/
COPY build.js .

RUN node build.js

# Stage 2: Serve the website
FROM nginx:alpine

COPY --from=builder /app/dist/ /usr/share/nginx/html/

EXPOSE 80