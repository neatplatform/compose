include ../common.mk


# -------------------------------------------------- CONTAINER --------------------------------------------------

up: alertmanager-config
clean: clean-files

.PHONY: alertmanager-config
alertmanager-config:
	@envsubst < alertmanager/config.yaml.tmpl > alertmanager/config.yaml

.PHONY: clean-files
clean-files:
	@rm -rf ./logs
	@rm -f alertmanager/config.yaml

# -------------------------------------------------- API --------------------------------------------------

.PHONY: loki-rules
loki-rules:
	@curl -s http://localhost:5100/loki/api/v1/rules | yq

.PHONY: mimir-rules
mimir-rules:
	@curl -s http://localhost:5200/prometheus/api/v1/rules | jq

.PHONY: grafana-rules
grafana-rules:
	@curl -s http://localhost:7200/api/v1/provisioning/alert-rules/export?format=json | jq

.PHONY: grafana-contactpoints
grafana-contactpoints:
	@curl -s http://localhost:7200/api/v1/provisioning/contact-points/export?format=json | jq

.PHONY: grafana-policies
grafana-policies:
	@curl -s http://localhost:7200/api/v1/provisioning/policies/export?format=json | jq

# -------------------------------------------------- MISC --------------------------------------------------

.PHONY: echo-svc
echo-svc:
	@cd volt && \
	 go run main.go service echo | tee ../logs/volt.service.echo.log
