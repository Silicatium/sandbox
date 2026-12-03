ARG VERSION="1.0.2"

FROM node:16 AS builder

ARG VERSION

WORKDIR /usr/src/myapp

COPY package*.json ./
RUN --mount=type=cache,target=/root/.npm \
    npm ci --no-audit --no-fund

COPY .browserslistrc babel.config.js tsconfig.json vue.config.js ./
COPY public ./public
COPY src ./src

RUN --mount=type=cache,target=/root/.npm \
    npm run build \
    && mkdir -p "build/frontend-${VERSION}" \
    && mv dist "build/frontend-${VERSION}/dist"


FROM node:16-alpine AS runtime

ARG VERSION

RUN --mount=type=cache,target=/root/.npm \
    npm install -g --no-audit --no-fund http-server@14.1.1 \
    && npm cache clean --force

WORKDIR /usr/src/myapp

COPY --from=builder /usr/src/myapp/build/frontend-${VERSION}/dist ./dist

EXPOSE 8888
CMD ["http-server", "dist", "-p", "8888", "--host", "0.0.0.0", "-P", "http://sandbox-backend:8081"]