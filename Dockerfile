ARG NODE_VERSION=22
FROM node:${NODE_VERSION}

WORKDIR /app

COPY package.json .
COPY package-lock.json .

RUN npm ci

COPY . .

RUN npm run build

CMD ["node", "-e", "console.log('Hello, World!')"]