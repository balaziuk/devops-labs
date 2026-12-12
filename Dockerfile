ARG NODE_VERSION=22
FROM node:${NODE_VERSION} AS builder

WORKDIR /app

COPY package.json .
COPY package-lock.json .

RUN npm ci

COPY . .

RUN npm run build


FROM node:${NODE_VERSION}-alpine

ARG VERSION
ARG REVISION

LABEL org.opencontainers.image.version=${VERSION}
LABEL org.opencontainers.image.revision=${REVISION}

WORKDIR /app

COPY --from=builder /app/dist .
COPY --from=builder /app/package.json .
COPY --from=builder /app/package-lock.json .

RUN npm ci --omit=dev

CMD ["node", "-e", "console.log('Hello, World!')"]