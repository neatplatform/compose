# compose

This repository contains *Docker Compose* files and service-specific configuration
for running local infrastructure stacks used in development and testing,
including observability and monitoring, databases, message queues, secret management, and security platforms.

## Tools

Install [Podman](https://podman.io):

```bash
# CLI
brew install podman
brew install podman-compose

# Start the Podman machine in rootful mode
podman machine init
podman machine set --rootful
podman machine start
```

## Stacks

| Stack | Description |
|-------|-------------|
| [Database](./database) | Common database systems |
| [Observability](./observability) | Observability stack |
| [Queue](./queue) | Messaging and queuing systems |

## Resources

  - **Compose**
    - [Docker Compose](https://docs.docker.com/compose)
    - [Podman Compose](https://podman-desktop.io/docs/compose)
