# cloud-check-agent-core

Automated container check runner for distributed tasks.

## Overview

Provides a lightweight, stateless container runtime with dual light and browser profiles for isolated automated command execution.

## Container Profiles

- `light`: Go runtime (`cloud-check-core`) + CLI utilities (`Dockerfile.light`)
- `browser`: Playwright Chromium + CLI utilities (`Dockerfile.browser`)

## Automation Workflows

- `.github/workflows/ci-images.yml` (CI Images): Builds and publishes `ghcr.io/vans-netizen/cloud-check-agent-core:light` and `:browser`
- `.github/workflows/run-task.yml` (Run Task): On-demand dispatch runner

## Local Development

```bash
make test
make build
```
