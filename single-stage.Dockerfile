FROM node:22-alpine

RUN apk add --no-cache nginx

COPY default.conf /etc/nginx/http.d/default.conf

WORKDIR /app

COPY src/ ./src/
COPY build.js .

RUN node build.js && cp -r /app/dist/. /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
