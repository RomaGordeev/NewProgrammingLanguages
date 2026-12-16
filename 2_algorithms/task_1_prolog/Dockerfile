FROM debian:bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends swi-prolog-nox && rm -rf /var/lib/apt/lists/*
COPY . .
CMD ["swipl", "-q", "-s", "main.pl", "-g", "main", "-t", "halt"]
