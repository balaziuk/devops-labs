ARG NODE_VERSION=22
FROM node:${NODE_VERSION}

WORKDIR /app

COPY . .

RUN npm ci

RUN npm run build

CMD ["node", "-e", "console.log('Hello, World!')"]