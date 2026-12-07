include ../common.mk


# -------------------------------------------------- CLI --------------------------------------------------

.PHONY: redis-cli
redis-cli:
	@podman container exec -it redis redis-cli --user redis --pass coffee --no-auth-warning

.PHONY: mysql-cli
mysql-cli:
	@podman container exec -it mysql mysql --user=root --password=coffee

.PHONY: postgres-cli
postgres-cli:
	@podman container exec -it postgres psql --username=postgres

.PHONY: cockroach-cli
cockroach-cli:
	@podman container exec -it cockroach cockroach sql --host=cockroach --certs-dir=/cockroach/certs

.PHONY: mongo-cli
mongo-cli:
	@podman container exec -it mongo mongosh --username=mongo --password=coffee

.PHONY: arangodb-cli
arangodb-cli:
	@podman container exec -it arangodb arangosh --server.password=coffee
