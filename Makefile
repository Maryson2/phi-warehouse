.PHONY: help install lint format test clean build

help:
	@echo "Phi Warehouse - Development Commands"
	@echo ""
	@echo "  make install     - Install all dependencies"
	@echo "  make lint        - Run linters (Python + Node)"
	@echo "  make format      - Format code (Black + Prettier)"
	@echo "  make test        - Run all tests"
	@echo "  make clean       - Clean build artifacts"
	@echo "  make build       - Build all Docker images"

install:
	@echo "Installing Python dependencies..."
	pip install -e ./shared/phi-common
	pip install -e ./shared/phi-types
	@echo "Installing control-plane services..."
	cd control-plane/phi-api && pip install -e .
	@echo "Installing Node.js dependencies..."
	cd control-plane/phi-ui && npm install
	@echo "Installing pre-commit hooks..."
	pre-commit install

lint:
	@echo "Linting Python code..."
	ruff check .
	@echo "Linting TypeScript/JavaScript..."
	cd control-plane/phi-ui && npm run lint

format:
	@echo "Formatting Python code..."
	black .
	ruff check --fix .
	@echo "Formatting TypeScript/JavaScript..."
	cd control-plane/phi-ui && npm run format

test:
	@echo "Running Python tests..."
	pytest
	@echo "Running TypeScript tests..."
	cd control-plane/phi-ui && npm test

clean:
	find . -type d -name __pycache__ -exec rm -r {} +
	find . -type f -name "*.pyc" -delete
	find . -type d -name "*.egg-info" -exec rm -r {} +
	rm -rf dist/ build/

build:
	@echo "Building Docker images..."
	docker-compose build
