FROM debian:bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ldc gcc libc6-dev && rm -rf /var/lib/apt/lists/*
COPY . .
RUN ldc2 main.d -of=main
CMD ["./main", "server"]
