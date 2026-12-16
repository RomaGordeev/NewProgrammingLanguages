FROM debian:bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends scala default-jdk-headless && rm -rf /var/lib/apt/lists/*
COPY . .
RUN scalac Main.scala
CMD ["scala", "-nc", "Main", "server"]
