#!/bin/bash
# Entrypoint script for ExaBGP container
# Starts ExaBGP

# Create ExaBGP CLI named pipes at runtime
mkdir -p /run/exabgp
rm -f /run/exabgp/exabgp.in /run/exabgp/exabgp.out
mkfifo /run/exabgp/exabgp.in /run/exabgp/exabgp.out
chmod 666 /run/exabgp/exabgp.in /run/exabgp/exabgp.out

# Create dnsExaBGP named pipes for pipe_redirect.sh
rm -f /run/dnsExaBGP.in /run/dnsExaBGP.out
mkfifo /run/dnsExaBGP.in /run/dnsExaBGP.out
chmod 666 /run/dnsExaBGP.in /run/dnsExaBGP.out

# Start ExaBGP (exec replaces shell, keeps container running)
echo "Starting ExaBGP..."
exec exabgp /etc/exabgp/exabgp.conf
