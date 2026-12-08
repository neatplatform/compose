# database

The `compose.yaml` file starts common database systems as containers for local development and testing.

Use it to quickly spin up the database an application depends on, run integration tests,
or experiment with a new data model without installing anything on the host.

## Quick Start

```bash
make up     # Start all databases
make down   # Stop all databases
make clean  # Delete all data volumes

make list  # Show all running containers
make logs  # Show a container's logs

make up svc="postgres redis"  # Start only the given services
```

Running every database at once requires a fair amount of memory.
If the Podman machine has limited memory, start only the services you need (`svc`) or increase it:

```bash
podman machine stop
podman machine set --memory 8192
podman machine start
```

### Interactive Shells

```bash
make redis-cli
make mysql-cli
make postgres-cli
make cockroach-cli
make mongo-cli
make arangodb-cli
```

## Services

| **Category** | **Service** | **Host Port** | **Container Port** | **Credentials** | **Web App** |
|----|----|----|----|----|----|
| Key-Value | **Redis** | `6379` | `6379` | `redis`/`coffee` | |
| SQL | **MySQL** | `3306` | `3306` | `root`/`coffee` | |
| | | `33060` | `33060` | | |
| SQL | **PostgreSQL** | `5432` | `5432` | `postgres`/`coffee` | |
| SQL | **CockroachDB** | `26257` | `26257` | `cockroach`/`coffee` | |
| | | `28080` | `8080` | `cockroach`/`coffee` | https://localhost:28080 |
| NoSQL | **MongoDB** | `27017` | `27017` | `mongo`/`coffee` | |
| NoSQL | **ArangoDB** | `8529` | `8529` | `root`/`coffee` | http://localhost:8529 |

Inside the `database` network, services are reachable by their service names (`redis:6379`, `postgres:5432`, etc.).

## Resources

  - **Key-Value**
    - [Redis](https://redis.io/docs/latest)
  - **SQL**
    - [MySQL](https://dev.mysql.com/doc/refman/en)
    - [PostgreSQL](https://www.postgresql.org/docs/current)
    - [CockroachDB](https://www.cockroachlabs.com/docs/stable)
  - **NoSQL**
    - [MongoDB](https://www.mongodb.com/docs/manual)
    - [ArangoDB](https://docs.arangodb.com/stable)
