# queue

The `compose.yaml` file starts common messaging and queuing systems as containers for local development and testing.

Use it to quickly spin up the message broker an application depends on, run integration tests,
or experiment with a new messaging pattern without installing anything on the host.

## Quick Start

```bash
make up     # Start all message brokers
make down   # Stop all message brokers
make clean  # Delete all data volumes

make list  # Show all running containers
make logs  # Show a container's logs

make up svc="nats kafka"  # Start only the given services
```

Running every message broker at once requires a fair amount of memory.
If the Podman machine has limited memory, start only the services you need (`svc`) or increase it:

```bash
podman machine stop
podman machine set --memory 8192
podman machine start
```

### Interactive Shells

```bash
make nats-cli      # nats CLI (nats-box), already connected to the server
make rabbitmq-cli  # rabbitmqctl, rabbitmq-diagnostics, rabbitmq-queues, ...
make kafka-cli     # kafka-topics.sh, kafka-console-producer.sh, ...
```

## Services

| **Service** | **Host Port** | **Container Port** | **Credentials** | **Web App** |
|----|----|----|----|----|
| **NATS** | `4222` | `4222` | `nats`/`coffee` | |
| | `8222` | `8222` | | http://localhost:8222 |
| **RabbitMQ** | `5672` | `5672` | `rabbitmq`/`coffee` | |
| | `15672` | `15672` | `rabbitmq`/`coffee` | http://localhost:15672 |
| **Kafka** | `9092` | `9092` | | |

Inside the `queue` network, services are reachable by their service names (`nats:4222`, `rabbitmq:5672`, etc.).

Kafka, Redpanda, and Pulsar return broker addresses to clients after the first connection,
so the address a client connects to depends on where the client runs:

| **Service** | **From the host** | **From the `queue` network** |
|----|----|----|
| Kafka | `localhost:9092` | `kafka:29092` |

  1. Pulsar in standalone mode advertises `localhost:6650` to clients.
     Clients in other containers cannot reach the broker through this address.

## Resources

  - [NATS](https://docs.nats.io)
  - [RabbitMQ](https://www.rabbitmq.com/docs)
  - [Kafka](https://kafka.apache.org/documentation)
