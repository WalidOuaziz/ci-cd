# Makefile for GeoServer CI/CD project
# Provides convenient commands for common development tasks
# Usage: make <target>

.PHONY: help up down logs test restart clean status ps

# Default target - show help
help:
	@echo "GeoServer CI/CD Project - Available Commands"
	@echo "============================================"
	@echo ""
	@echo "Development:"
	@echo "  make up          - Start GeoServer container"
	@echo "  make down        - Stop GeoServer container"
	@echo "  make restart     - Restart GeoServer container"
	@echo "  make logs        - View GeoServer logs"
	@echo "  make ps          - List running containers"
	@echo ""
	@echo "Testing:"
	@echo "  make test        - Run health check tests"
	@echo "  make test-verbose - Run tests with detailed output"
	@echo ""
	@echo "Cleanup:"
	@echo "  make clean       - Stop and remove containers"
	@echo "  make clean-all   - Remove containers and volumes"
	@echo ""
	@echo "Configuration:"
	@echo "  make config      - Validate docker-compose.yml"
	@echo ""

# Start containers
up:
	@echo "Starting GeoServer container..."
	docker-compose up -d
	@echo "✓ GeoServer is starting"
	@echo "   Access at: http://localhost:8080/geoserver"
	@sleep 10
	@echo "   Waiting for startup..."

# Stop containers
down:
	@echo "Stopping GeoServer container..."
	docker-compose down
	@echo "✓ GeoServer stopped"

# View logs
logs:
	@echo "Displaying GeoServer logs (Ctrl+C to exit)..."
	docker logs -f geoserver-app

# Restart containers
restart: down up
	@echo "✓ GeoServer restarted"

# Run tests
test:
	@echo "Running GeoServer health checks..."
	bash scripts/test.sh

# Run tests with verbose output
test-verbose:
	@echo "Running GeoServer health checks (verbose)..."
	bash -x scripts/test.sh

# List processes
ps:
	@echo "Running containers:"
	docker ps --filter "name=geoserver"

# View container status
status:
	@echo "Container status:"
	docker ps -a --filter "name=geoserver-app"

# Clean up - stop and remove containers
clean:
	@echo "Cleaning up containers..."
	docker-compose down
	@echo "✓ Cleanup complete"

# Full clean - remove containers and volumes
clean-all:
	@echo "Removing containers and volumes..."
	docker-compose down -v
	@echo "✓ Full cleanup complete"

# Validate configuration
config:
	@echo "Validating docker-compose.yml..."
	docker-compose config
	@echo "✓ Configuration is valid"

# Initialize project
init: config up
	@echo "✓ Project initialized"
	@echo "Run 'make test' to verify installation"

# Show this help
.DEFAULT_GOAL := help
