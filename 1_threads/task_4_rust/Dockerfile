FROM rust:1.85
WORKDIR /app

COPY . .
RUN rustc -O main.rs -o main
CMD ["./main"]
