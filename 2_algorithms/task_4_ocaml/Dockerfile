FROM debian:bookworm-slim
WORKDIR /app
RUN apt-get update && apt-get install -y --no-install-recommends ocaml && rm -rf /var/lib/apt/lists/*
COPY . .
RUN ocamlc -o main main.ml
CMD ["./main"]
