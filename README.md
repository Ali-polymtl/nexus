# Nexus

Nexus is my Raspberry Pi 5 home server. It runs Debian 13. I use Docker for services, Portainer to inspect containers and Tailscale to reach the machine over SSH when I'm away.

## Checking the server

When Portainer is unreachable, I check the host first. From a terminal on the Pi, run:

```sh
sh check.sh
```

The script checks the SSH, Tailscale and Docker services, then asks Docker whether the Portainer container is running. It assumes the container is named `portainer`. For a different name, run `sh check.sh my-container`.

A failed Docker query can also mean your account lacks access to the daemon. The script reports that separately from a stopped container. Exit status is zero only when all checks pass.

These checks cover local processes. They don't test connectivity from a second device or the Portainer web interface.

## What stays on the Pi

This repository contains operating notes and a diagnostic script. I keep the live configuration, device addresses, keys and Portainer data off GitHub.
