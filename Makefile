.SILENT:
.PHONY: all

validate: sync
	docker run --rm \
		-v $(CURDIR):/work \
		-w /work \
		-e RENOVATE_TOKEN=$${GITHUB_TOKEN} \
		-i renovate/renovate:latest \
		renovate-config-validator *.json*

version: sync
	docker run --rm \
		-i renovate/renovate:latest \
		renovate --version

sync:
	docker pull --quiet renovate/renovate:latest
