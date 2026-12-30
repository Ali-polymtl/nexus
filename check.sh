#!/bin/sh
failed=0
for service in ssh tailscaled docker; do
    if systemctl is-active --quiet "$service"; then
        echo "$service active"
    else
        echo "$service inactive or unavailable" >&2
        failed=1
    fi
done

name=${1:-portainer}
if ! docker info >/dev/null 2>&1; then
    echo "Cannot query Docker. Check daemon status and access permissions." >&2
    exit 1
fi
if state=$(docker container inspect --format '{{.State.Status}}' -- "$name"); then
    echo "$name $state"
    [ "$state" = running ] || failed=1
else
    echo "Cannot inspect $name" >&2
    failed=1
fi
exit "$failed"
