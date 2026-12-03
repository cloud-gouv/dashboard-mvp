FROM rust:1.100-trixie AS build
WORKDIR /src
COPY Cargo.toml Cargo.lock ./
COPY src ./src
RUN cargo build --release --locked

FROM debian:trixie-slim
COPY --from=build /src/target/release/dashboard /dashboard
USER 1000
EXPOSE 8080
CMD ["/dashboard"]
