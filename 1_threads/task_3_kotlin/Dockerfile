FROM debian:bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends kotlin && rm -rf /var/lib/apt/lists/*
COPY . .
RUN kotlinc Main.kt -include-runtime -d main.jar
CMD ["java", "-jar", "main.jar"]
