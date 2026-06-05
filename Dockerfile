FROM --platform=linux/amd64 ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-server \
    curl \
    wget \
    telnet \
    netcat-openbsd \
    iputils-ping \
    dnsutils \
    procps \
    iproute2 \
    net-tools \
    traceroute \
    tcpdump \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

CMD ["/bin/bash"]
