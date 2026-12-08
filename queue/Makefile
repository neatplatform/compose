include ../common.mk


# -------------------------------------------------- CLI --------------------------------------------------

.PHONY: nats-cli
nats-cli:
	@podman container run --rm -it \
	   --hostname nats-box \
	   --network $(COMPOSE_PROJECT)_queue \
	   --env NATS_URL=nats://nats:coffee@nats:4222 \
	     docker.io/natsio/nats-box:0.20.2

.PHONY: rabbitmq-cli
rabbitmq-cli:
	@podman container exec -it rabbitmq bash

.PHONY: kafka-cli
kafka-cli:
	@podman container exec -it --workdir /opt/kafka/bin kafka bash
