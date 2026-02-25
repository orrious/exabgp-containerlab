FROM oraclelinux:9-slim

# Install Python, pip, and network/utility tools
RUN microdnf install -y python3 python3-pip procps-ng iproute iputils nano vim-minimal && \
    microdnf clean all

# Install ExaBGP
RUN pip3 install exabgp

# Create directories
RUN mkdir -p /etc/exabgp /run /usr/local/etc/exabgp

# Generate ExaBGP environment file
RUN exabgp env > /usr/local/etc/exabgp/exabgp.env

# Copy configuration and scripts
COPY pipe_redirect.sh /etc/exabgp/pipe_redirect.sh
COPY exabgp.conf /etc/exabgp/exabgp.conf
COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /etc/exabgp/pipe_redirect.sh /entrypoint.sh

# ExaBGP listens on port 179 by default
EXPOSE 179

# Set environment variable for ExaBGP
ENV exabgp_daemon_daemonize=false
ENV exabgp_log_all=true
ENV exabgp_log_level=INFO

# Run ExaBGP via entrypoint
CMD ["/entrypoint.sh"]
