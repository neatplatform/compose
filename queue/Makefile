include ../common.mk


#### CLI

.PHONY: nats-cli
nats-cli: ## Open a NATS shell (nats-box)
	@podman container run --rm -it \
	   --hostname nats-box \
	   --network $(COMPOSE_PROJECT)_queue \
	   --env NATS_URL=nats://nats:coffee@nats:4222 \
	     docker.io/natsio/nats-box:0.20.2

.PHONY: rabbitmq-cli
rabbitmq-cli: ## Open a shell in the RabbitMQ container
	@podman container exec -it rabbitmq bash

.PHONY: kafka-cli
kafka-cli: ## Open a shell in the Kafka container (in the Kafka bin directory)
	@podman container exec -it --workdir /opt/kafka/bin kafka bash
