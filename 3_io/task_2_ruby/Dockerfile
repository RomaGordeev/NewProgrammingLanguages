FROM debian:bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ruby && rm -rf /var/lib/apt/lists/*
COPY . .
CMD ["sh", "-c", "ruby main.rb readings.tsv < input.txt"]
