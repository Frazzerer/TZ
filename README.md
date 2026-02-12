Tiny Web Service with Nginx Reverse Proxy

This repository contains a containerized solution for a web service running behind an Nginx reverse proxy with rate-limiting, X-Request-ID headers, and health checks.
Project Structure

    docker-compose.yml: Defines the app and proxy services.

    nginx/nginx.conf: Nginx configuration (Rate limit: 10r/s, status 429).

    Makefile: Automation commands for deployment and testing.

    .env.example: Template for environment variables.

Prerequisites

    Docker & Docker Compose

    Make (build-essential)

How to Run

    Setup environment variables:
    Bash

    cp .env.example .env

    (By default, ENV_NAME is set to local)

    Spin up the containers:
    Bash

    make up

    Check container status: Wait about 10 seconds for health checks to pass, then run:
    Bash

    docker ps

Testing

Run the automated test suite to verify Rate Limiting and JSON output:
Bash

make test

Expected Outputs:

    Health Check: curl returns a JSON object with env: local.

    X-Request-ID: Every response header contains a unique Request ID.

    Rate Limiting: Sending more than 10 requests per second will result in HTTP 429 (Too Many Requests).

Infrastructure Details

    Nginx Proxy: Listens on port 8080. Forwards traffic to the app container.

    Rate Limit: Configured using limit_req_zone with a 10r/s rate and a burst of 5.

    Health Checks: - App: Checks internal availability on port 8080.

        Proxy: Depends on App status and monitors the /healthz endpoint.

Cleanup

To stop and remove all containers, networks, and volumes:
Bash

make down
