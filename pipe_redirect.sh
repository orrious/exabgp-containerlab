#!/bin/bash
#
# Bidirectional pipe redirection script for ExaBGP
# Redirects STDIN (messages from ExaBGP) -> /run/dnsExaBGP.out
# Redirects /run/dnsExaBGP.in (commands to ExaBGP) -> STDOUT
#
# NOTE: FIFOs are created by entrypoint.sh before ExaBGP starts

# Cleanup on exit
cleanup() {
    kill $BG_PID 2>/dev/null
    exec 3>&- 2>/dev/null
}
trap cleanup EXIT

# Open output FIFO read-write to prevent blocking
exec 3<>/run/dnsExaBGP.out

# Background process: Read from input pipe and write to STDOUT
# This sends commands TO ExaBGP
# tail -f keeps the FIFO open and reads continuously
tail -f /run/dnsExaBGP.in &
BG_PID=$!

# Foreground process: Read from STDIN and write to output pipe (FD 3)
# This receives messages FROM ExaBGP and makes them available
while IFS= read -r line; do
    echo "$line" >&3
done
