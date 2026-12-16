FROM swift:6.0
WORKDIR /app

COPY . .
RUN swiftc main.swift -o main
CMD ["./main"]
