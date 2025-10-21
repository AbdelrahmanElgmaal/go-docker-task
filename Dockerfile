# Use official Go image
FROM golang:1.21-alpine

WORKDIR /app

COPY . .

# Create a Go module (since we don't have go.mod locally)
RUN go mod init go-docker-task && go mod tidy

RUN go build -o main .

# Expose port 8080
EXPOSE 8080

# Run the app
CMD ["./main"]
