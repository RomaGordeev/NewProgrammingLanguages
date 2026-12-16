FROM debian:bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ghc && rm -rf /var/lib/apt/lists/*
COPY . .
RUN ghc -O2 Main.hs -o main
CMD ["./main"]
