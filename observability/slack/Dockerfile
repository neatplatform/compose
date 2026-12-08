# BUILD STAGE
FROM golang:1.27.4-alpine AS builder
RUN apk add --no-cache git
WORKDIR /app
COPY . .
RUN go mod download
RUN CGO_ENABLED=0 go build -o slack

# FINAL STAGE
FROM alpine:3.25.0
WORKDIR /app
COPY --from=builder /app/slack .
RUN chown -R nobody:nogroup ./slack
USER nobody
ENTRYPOINT [ "./slack" ]
