FROM rust:1.85 as builder

WORKDIR /app
COPY . .
RUN cargo build --release

FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y libsqlite3-0 && rm -rf /var/lib/apt/lists/*

COPY --from=builder /app/target/release/daily-grind /usr/local/bin/daily-grind
COPY --from=builder /app/migrations /migrations

ENV DATABASE_URL=sqlite:///data/daily-grind.db

CMD ["daily-grind"]
