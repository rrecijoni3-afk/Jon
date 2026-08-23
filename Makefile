.PHONY: test test-unit test-smoke build-api build-worker clean

# Ekzekuton te gjitha testet
test: test-unit test-smoke

# Testet unitare ne Python
test-unit:
	@echo "Po ekzekutohen Unit Tests..."
	python3 -m unittest discover -s api

# Smoke tests ne Kubernetes
test-smoke:
	@echo "Po ekzekutohen Smoke Tests..."
	chmod +x tests/smoke_test.sh
	./tests/smoke_test.sh

# Build lokal i imazheve Docker
build:
	docker build -t localhost:5001/api-service:latest ./api
	docker build -t localhost:5001/worker-service:latest ./worker

# Pastrimi i skedareve te perkohshem
clean:
	find . -type d -name "_pycache_" -exec rm -rf {} +
	rm -f sbom-*.json
