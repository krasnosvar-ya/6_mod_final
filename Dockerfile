# Build stage
FROM golang:1.25-alpine AS builder

WORKDIR /app

# Copy go mod and sum files
COPY go.mod go.sum ./

# Download all dependencies
RUN go mod download

# Copy the source code
COPY . .

# Build the application
RUN CGO_ENABLED=1 GOOS=linux go build -o /app/parcel-tracker

# Final stage
FROM alpine:latest

WORKDIR /app

# Install SQLite
RUN apk --no-cache add sqlite

# Copy the binary from builder
COPY --from=builder /app/parcel-tracker .
# Copy the SQLite database
COPY --from=builder /app/tracker.db .

# Command to run the application
ENTRYPOINT ["./parcel-tracker"]
