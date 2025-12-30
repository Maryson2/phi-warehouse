# Phi Warehouse Intelligence Platform

Distributed Warehouse Intelligence Platform (WIP) that overlays existing WMS, WES, and WCS systems.

## Architecture

- **Control Plane**: Cloud SaaS services (API, UI, Orchestration, Optimization)
- **Data Plane**: Edge services (CCTV, CV, Connectors, Dashboards)

## Quick Start

### Prerequisites

- Python 3.11+
- Node.js 20+
- Docker & Docker Compose
- Make

### Installation

# Install all dependencies
make install

# Run pre-commit hooks setup
pre-commit install### Development

# Start local services
docker-compose up -d

# Run linters
make lint

# Format code
make format

# Run tests
make test### Project Structure
