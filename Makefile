REPO = nresare
VERSION = v20260311.1

build:
	docker buildx build --platform linux/amd64,linux/arm64 \
		-t $(REPO)/pythonbuilder:$(VERSION) \
		-t $(REPO)/pythonbuilder:latest \
		--push .
