ARG VERSION="1.0.2"

FROM golang:alpine3.19 AS builder

ARG VERSION

WORKDIR /usr/src/myapp

COPY go.mod go.sum ./
RUN --mount=type=cache,target=/go/pkg/mod \
    go mod download

COPY cmd ./cmd
COPY internal ./internal

RUN --mount=type=cache,target=/go/pkg/mod \
    --mount=type=cache,target=/root/.cache/go-build \
    CGO_ENABLED=0 GOOS=linux go build \
      -trimpath \
      -ldflags="-w -s" \
      -o "./build/backend-${VERSION}/app" \
      ./cmd/api


FROM alpine AS runtime

ARG VERSION

WORKDIR /usr/src/myapp

COPY --from=builder /usr/src/myapp/build/backend-${VERSION}/app .

USER 65532:65532

EXPOSE 8081
CMD ["./app"]