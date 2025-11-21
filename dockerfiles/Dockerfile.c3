# Dockerfile for C3 - Ubuntu 20.10 (groovy)
FROM ubuntu:20.10

# Configure old-releases since 20.10 is EOL
RUN sed -i -e 's|http://archive.ubuntu.com|http://old-releases.ubuntu.com|g' /etc/apt/sources.list && \
    sed -i -e 's|http://security.ubuntu.com|http://old-releases.ubuntu.com|g' /etc/apt/sources.list

# Update and install OpenSSH client and necessary tools
RUN apt-get update && \
    apt-get install -y openssh-client tcpdump net-tools iputils-ping vim && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Keep container running
CMD ["tail", "-f", "/dev/null"]
