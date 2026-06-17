# Build stage for frontend
FROM node:18-alpine AS frontend-builder

WORKDIR /app/frontend

COPY frontend/package*.json ./
RUN npm ci

COPY frontend . ./
RUN npm run build

# Build stage for Go backend
FROM golang:1.23-alpine AS backend-builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -a -installsuffix cgo -o bin/natsws ./cmd/natsws/main.go

# Final stage
FROM alpine:latest

RUN apk --no-cache add ca-certificates curl

WORKDIR /app

COPY --from=backend-builder /app/bin/natsws .
COPY --from=frontend-builder /app/static ./static

EXPOSE 8000

CMD ["./natsws", "serve", "--listen", "0.0.0.0:8000"]
