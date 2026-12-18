# AGENTS.md

Guidance for AI coding agents working in this repository.

## Purpose

This repository holds *Docker Compose* files and service configuration
for running local infrastructure stacks used in development and testing.

The stacks run with **Podman** (`podman compose`) in rootful mode, not Docker.

Nothing here is meant for production; credentials are deliberately simple.

## Structure

```
common.mk             Shared Make targets included by every stack Makefile
.github/workflows/    CI workflows that validate pull requests and merge queue changes
database/             Relational, document, graph, and key-value databases
queue/                Message brokers and event streaming platforms
observability/        Metrics, logs, traces, profiles, and alerting
  docs/               Design notes: alerting, data models, pipelines, best practices
  volt/               Go CLI for synthetic telemetry and the `alert-receiver` webhook
  slack/              Go service for experimenting with Slack app callbacks
```

Each stack directory follows the same layout:

  - `compose.yaml` — the stack definition, with a top-level `name:` matching the directory.
  - `Makefile` — `include ../common.mk`, plus stack-specific targets (CLI shells, API queries).
  - `README.md` — usage, ports, and credentials for the stack.
  - `<service>/` — one subdirectory per service holding its config files, mounted read-only.

## Common Commands

Run these from inside a stack directory:

```bash
make help         # List available targets
make up           # Start the stack (svc="foo bar" to start only some services)
make down         # Stop and remove containers (also accepts svc=...)
make list         # Show the stack's containers
make logs         # Pick a container and follow its logs
make clean        # Remove the stack's volumes
```

The observability stack renders `alertmanager/config.yaml` from `config.yaml.tmpl`
with `envsubst` on `make up` and expects `SLACK_APP_AUTH_TOKEN` to be exported.
The generated file and `logs/` are git-ignored; do not commit them.

The Go tools (`observability/volt`, `observability/slack`) are standalone modules with their own `go.mod`;
build with `make build` (or an image with `make image`) inside each directory.

## Conventions

  - **Service Blocks**
    - Each service in `compose.yaml` has a comment above it with its name, description, and source and registry URLs.
    - Keep this format for new services (the `update-container-images` skill relies on these URLs).
  - **Pinned Images**
    - Always pin an exact image tag; never use `latest`.
  - **Container Settings**
    - Set `container_name` and `hostname` to the service name,
      use `restart: unless-stopped`, and attach to the stack's network.
  - **Networks**
    - Each stack has its own bridge network with a fixed subnet
      - `observability`: 172.20.0.0/24
      - `database`: 172.21.0.0/24
      - `queue`: 172.22.0.0/24
    - Pick an unused subnet for a new stack.
  - **Ports**
    - Annotate each published port with an inline comment naming the protocol.
    - Check for host port conflicts across all stacks before adding one.
  - **Volumes**
    - Declare named volumes at the top of `compose.yaml` as `<service>_data: {}`.
    - If a non-root image writes to a volume whose mount path does not exist in the image, set `user: "0:0"`.
      Docker creates that volume owned by root, so the service cannot write to it in CI.
      Podman gives it to the image user, so it works locally.
  - **Make Targets**
    - Document user-facing targets with a `## description` comment
      and group them under `#### Section` headings so `make help` picks them up.
    - Put generic behaviour in `common.mk`; keep stack-specific targets in the stack's Makefile.

## Adding a New Stack

  1. Create `<stack>/compose.yaml` with `name: <stack>` and a dedicated network and subnet.
  2. Create `<stack>/Makefile` that includes `../common.mk`.
  3. Add a `<stack>/README.md` and a row to the **Stacks** table in the root `README.md`.

## Verifying Changes

  - Validate a compose file: `podman compose -f compose.yaml config`.
  - Bring the affected services up with `make up svc=<name>` and check `make logs`.
  - For Makefile changes, run `make help` to confirm targets render correctly.
