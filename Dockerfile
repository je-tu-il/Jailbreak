FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y gcc clang make python3 rizin && rm -rf /var/lib/apt/lists/*
WORKDIR /research
COPY . .
CMD ["bash"]
