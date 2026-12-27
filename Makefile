BINARY := cloud-check-core
IMAGE_BASE := ghcr.io/vans-netizen/cloud-check-agent-core

.PHONY: build test docker-light docker-browser

build:
	CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o bin/$(BINARY) .

test:
	go test -race ./...

docker-light:
	docker build -f Dockerfile.light -t $(IMAGE_BASE):light .

docker-browser:
	docker build -f Dockerfile.browser -t $(IMAGE_BASE):browser .
