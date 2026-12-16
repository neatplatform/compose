include ../common.mk


# Hooks into the shared targets.

up: alertmanager-config
clean: clean-files

.PHONY: alertmanager-config
alertmanager-config:
	@envsubst < alertmanager/config.yaml.tmpl > alertmanager/config.yaml

.PHONY: clean-files
clean-files:
	@rm -rf ./logs
	@rm -f alertmanager/config.yaml


#### API

.PHONY: loki-rules
loki-rules: ## Show Loki alerting and recording rules
	@curl -s http://localhost:5100/loki/api/v1/rules | yq

.PHONY: mimir-rules
mimir-rules: ## Show Mimir alerting and recording rules
	@curl -s http://localhost:5200/prometheus/api/v1/rules | jq

.PHONY: grafana-rules
grafana-rules: ## Export Grafana alert rules
	@curl -s http://localhost:7200/api/v1/provisioning/alert-rules/export?format=json | jq

.PHONY: grafana-contactpoints
grafana-contactpoints: ## Export Grafana contact points
	@curl -s http://localhost:7200/api/v1/provisioning/contact-points/export?format=json | jq

.PHONY: grafana-policies
grafana-policies: ## Export Grafana notification policies
	@curl -s http://localhost:7200/api/v1/provisioning/policies/export?format=json | jq


#### Tools

.PHONY: echo-svc
echo-svc: ## Run the volt echo service and log to logs/volt.service.echo.log
	@cd volt && \
	 go run main.go service echo | tee ../logs/volt.service.echo.log
