FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y \
    curl ca-certificates && \
    rm -rf /var/lib/apt/lists/*

RUN curl -SsL https://playit-cloud.github.io/ppa/key.gpg \
    | apt-key add -

RUN apt-get update && apt-get install -y playit

CMD ["playit"]
