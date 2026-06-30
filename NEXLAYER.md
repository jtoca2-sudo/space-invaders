# Nexlayer — space-invaders

<!-- nexlayer:meta version=1 analyzed=2026-06-30T02:43:16Z repo=https://github.com/jtoca2-sudo/space-invaders branch=master -->

> **For AI agents (Claude Code, Cursor, Gemini CLI, Copilot):**
> This file is the **project context** for this Nexlayer deployment — tech stack, env vars, secrets, live URL.
> For full platform detail (nexlayer.yaml schema, Dockerfile rules, CI/CD, task recipes) read **`nexlayer.skills`** in this repo.
>
> **Critical rules (full detail in `nexlayer.skills`):**
> - Inter-pod refs: `${podName:port}` only — never `localhost` or bare hostnames
> - Docker Hub images: prefix with `mirror.gcr.io/library/` — bare tags fail on the cluster
> - Secrets: set in the Nexlayer dashboard — never commit to `nexlayer.yaml` or Dockerfile
>
> **This file:** `agent-managed` sections update automatically. `user-editable` sections (Local Development Setup, Nexlayer Deployment Plan, Build Notes) are yours — preserved across re-analysis.

## Project Summary
<!-- nexlayer:section agent-managed=project_summary -->
A client-side web-based implementation of the classic Space Invaders arcade game, contained within a single HTML file using JavaScript for game logic and rendering.
<!-- nexlayer:end -->

## Technology Stack
<!-- nexlayer:section agent-managed=tech_stack -->
| Name | Kind | Version | Detected From |
|------|------|---------|---------------|
| HTML5 | language | 5 | space_invaders.html |
| JavaScript | language | ES6 | space_invaders.html |
| CSS3 | language | 3 | space_invaders.html |
<!-- nexlayer:end -->

## Repository Structure
<!-- nexlayer:section agent-managed=structure_map -->
- space_invaders.html — Single file containing HTML structure, CSS styling, and JavaScript game engine logic.
<!-- nexlayer:end -->

## External Services Required
<!-- nexlayer:section agent-managed=external_deps -->
_No external services detected._
<!-- nexlayer:end -->

## Local Development Setup
<!-- nexlayer:section user-editable=local_setup -->
### Prerequisites

- Web Browser (Chrome/Firefox/Edge)

### Steps

1. `open space_invaders.html` — Open the file directly in any modern web browser to play the game.

<!-- nexlayer:end -->

## Nexlayer Setup
<!-- nexlayer:section agent-managed=nexlayer_setup -->
### nexlayer.yaml

```yaml
application:
  name: space-invaders
  pods:
    - name: app
      image: "registry.nexlayer.io/user_01kq3k0j92r51j3wcf2bzawq2m/space-invaders:19f16689a4b"
      path: /
      servicePorts:
        - 80
      vars: {}
```

<!-- nexlayer:end -->

## Nexlayer Deployment Plan
<!-- nexlayer:section user-editable=deployment_plan -->
### Pod Topology

| Pod | Image | Port | Role |
|-----|-------|------|------|
| game-web | mirror.gcr.io/library/nginx:alpine | 80 | web |

### Deployment notes

- Since the application is a static HTML file, it is deployed via a lightweight Nginx pod to serve the content.
- No backend or database is required for this specific implementation.

<!-- nexlayer:end -->

## Build Notes
<!-- nexlayer:section user-editable=build_notes -->
<!-- Add notes for future builds here — preserved across re-analysis -->
<!-- nexlayer:end -->

## Nexlayer Configuration
<!-- nexlayer:section agent-managed=nexlayer_config -->
**Last deployed:** 2026-06-30T02:46:13Z  
**Live URL:** https://pure-sturgeon-space-invaders.cloud.nexlayer.ai  
**Runtime:** generic · **Port:** 80  
**Deploy branch:** master  

```yaml
application:
  name: space-invaders
  pods:
    - name: app
      image: "registry.nexlayer.io/user_01kq3k0j92r51j3wcf2bzawq2m/space-invaders:19f16689a4b"
      path: /
      servicePorts:
        - 80
      vars: {}
```
<!-- nexlayer:end -->

## Build History
<!-- nexlayer:section agent-managed=build_history -->
| Date | Status | Notes |
|------|--------|-------|
| 2026-06-30T02:43:16Z | analyzed | initial repo analysis |
| 2026-06-30T02:46:13Z | success | deployed https://pure-sturgeon-space-invaders.cloud.nexlayer.ai |
<!-- nexlayer:end -->
