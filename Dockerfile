FROM --platform=linux/amd64 central-docker-remote.artifactory.alm.corp.hmrc.gov.uk/ubuntu:24.04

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
    git \
    shellcheck \
    && rm -rf /var/lib/apt/lists/*


RUN curl -k -L https://get.helm.sh/helm-v3.14.0-linux-amd64.tar.gz -o helm.tar.gz \
    && tar -xzf helm.tar.gz \
    && mv linux-amd64/helm /usr/local/bin/helm \
    && chmod +x /usr/local/bin/helm \
    && rm -rf helm.tar.gz linux-amd64

RUN wget --no-check-certificate -O hadolint https://github.com/hadolint/hadolint/releases/latest/download/hadolint-Linux-x86_64 \
    && chmod +x hadolint \
    && mv hadolint /usr/local/bin/

CMD ["/bin/bash"]
