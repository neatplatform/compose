include ../common.mk


#### CLI

.PHONY: redis-cli
redis-cli: ## Open a Redis shell
	@podman container exec -it redis redis-cli --user redis --pass coffee --no-auth-warning

.PHONY: mysql-cli
mysql-cli: ## Open a MySQL shell
	@podman container exec -it mysql mysql --user=root --password=coffee

.PHONY: postgres-cli
postgres-cli: ## Open a PostgreSQL shell
	@podman container exec -it postgres psql --username=postgres

.PHONY: cockroach-cli
cockroach-cli: ## Open a CockroachDB SQL shell
	@podman container exec -it cockroach cockroach sql --host=cockroach --certs-dir=/cockroach/certs

.PHONY: mongo-cli
mongo-cli: ## Open a MongoDB shell
	@podman container exec -it mongo mongosh --username=mongo --password=coffee

.PHONY: arangodb-cli
arangodb-cli: ## Open an ArangoDB shell
	@podman container exec -it arangodb arangosh --server.password=coffee
