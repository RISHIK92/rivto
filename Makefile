# AI Router SDK Makefile

.PHONY: help build test clean docker-build docker-up docker-down install-deps proto

# Default target
help:
	@echo "Available targets:"
	@echo "  build          - Build all components"
	@echo "  test           - Run all tests"
	@echo "  clean          - Clean build artifacts"
	@echo "  docker-build   - Build Docker images"
	@echo "  docker-up      - Start services with Docker Compose"
	@echo "  docker-down    - Stop Docker Compose services"
	@echo "  install-deps   - Install all dependencies"
	@echo "  proto          - Generate protobuf files"
	@echo "  dev-router     - Run router in development mode"
	@echo "  dev-dashboard  - Run dashboard in development mode"

# Build targets
build: build-router build-dashboard-backend build-dashboard-frontend

build-router:
	@echo "Building router..."
	cd router && go build -o bin/server cmd/server/main.go

build-dashboard-backend:
	@echo "Building dashboard backend..."
	cd dashboard/backend && npm install && npm run build

build-dashboard-frontend:
	@echo "Building dashboard frontend..."
	cd dashboard/frontend && npm install && npm run build

# Test targets
test: test-router test-dashboard-backend test-sdks

test-router:
	@echo "Testing router..."
	cd router && go test ./...

test-dashboard-backend:
	@echo "Testing dashboard backend..."
	cd dashboard/backend && npm test

test-sdks:
	@echo "Testing Node.js SDK..."
	cd sdk/node && npm test
	@echo "Testing Python SDK..."
	cd sdk/python && python -m pytest

# Clean targets
clean:
	@echo "Cleaning build artifacts..."
	cd router && rm -rf bin/
	cd dashboard/backend && rm -rf dist/ node_modules/
	cd dashboard/frontend && rm -rf .next/ node_modules/
	cd sdk/node && rm -rf node_modules/
	cd sdk/python && rm -rf build/ dist/ *.egg-info/

# Docker targets
docker-build:
	@echo "Building Docker images..."
	docker-compose -f deployments/docker-compose.yml build

docker-up:
	@echo "Starting services with Docker Compose..."
	docker-compose -f deployments/docker-compose.yml up -d

docker-down:
	@echo "Stopping Docker Compose services..."
	docker-compose -f deployments/docker-compose.yml down

docker-logs:
	@echo "Showing Docker Compose logs..."
	docker-compose -f deployments/docker-compose.yml logs -f

# Development targets
dev-router:
	@echo "Starting router in development mode..."
	cd router && go run cmd/server/main.go

dev-dashboard-backend:
	@echo "Starting dashboard backend in development mode..."
	cd dashboard/backend && npm run dev

dev-dashboard-frontend:
	@echo "Starting dashboard frontend in development mode..."
	cd dashboard/frontend && npm run dev

# Dependency installation
install-deps:
	@echo "Installing dependencies..."
	cd router && go mod download && go mod tidy
	cd dashboard/backend && npm install
	cd dashboard/frontend && npm install
	cd sdk/node && npm install
	cd sdk/python && pip install -e .

# Protocol Buffer generation
proto:
	@echo "Generating protobuf files..."
	cd router && protoc --go_out=. --go-grpc_out=. api/ai.proto

# Linting
lint:
	@echo "Running linters..."
	cd router && go vet ./... && go fmt ./...
	cd dashboard/backend && npm run lint
	cd dashboard/frontend && npm run lint

# Setup development environment
setup-dev: install-deps proto
	@echo "Setting up development environment..."
	@echo "Development environment ready!"
	@echo "Run 'make dev-router' to start the router"
	@echo "Run 'make dev-dashboard-backend' to start the dashboard backend"
	@echo "Run 'make dev-dashboard-frontend' to start the dashboard frontend"

# Production deployment
deploy-k8s:
	@echo "Deploying to Kubernetes..."
	kubectl apply -f deployments/k8s/

# Database setup
setup-db:
	@echo "Setting up database..."
	# Add database migration commands here

# Monitoring
logs-router:
	@echo "Following router logs..."
	docker-compose -f deployments/docker-compose.yml logs -f ai-router

logs-dashboard:
	@echo "Following dashboard logs..."
	docker-compose -f deployments/docker-compose.yml logs -f dashboard-backend dashboard-frontend

# Release
release:
	@echo "Creating release..."
	# Add release automation here
