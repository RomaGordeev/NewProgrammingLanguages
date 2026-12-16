FROM debian:bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends nim gcc libc6-dev && rm -rf /var/lib/apt/lists/*
COPY . .
RUN nim c -d:release -o:main main.nim
CMD ["sh", "-c", "./main contacts.tsv < commands.txt"]
