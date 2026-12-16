FROM debian:bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends groovy default-jre-headless && rm -rf /var/lib/apt/lists/*
COPY . .
ENV JAVA_HOME=/usr/lib/jvm/default-java
CMD ["groovy", "main.groovy", "server"]
