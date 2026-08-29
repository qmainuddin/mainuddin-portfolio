# Architecture decisions

## 2026-08-29 — Static portfolio in an unprivileged container

The holding page is a React and Vite static build served by `nginx-unprivileged` on port 8080. This avoids a production JavaScript server for a content-only page, reduces the runtime attack surface and keeps resource use low.

The container joins the existing external Docker network `stack`; its port is not published on the host. Caddy reaches it by the unique service name `portfolio` and owns public TLS.

## 2026-08-29 — Validated, serial GitOps deployments

Pull requests and default-branch pushes run dependency audit, unit test, lint, build, container build and a health smoke test. Production uses a protected GitHub environment and a concurrency group so only one release changes the portfolio at a time.

CI transfers the exact tested Docker image over SSH rather than giving the VPS a GitHub or registry token. The remote release validates Caddy before reloading, waits for container health, and restores the prior image tag and Caddy snippet on failure.

Production jobs remain disabled unless the repository variable `DEPLOY_ENABLED` is exactly `true`. Bootstrap creates and tests the deploy path before enabling this gate, preventing the first repository push from attempting a premature release.

## 2026-08-29 — Secrets and host trust

The production environment will hold `VPS_HOST`, `VPS_USER`, `VPS_SSH_KEY` and `VPS_KNOWN_HOSTS`. Known-host verification stays enabled; the workflow never accepts an unknown SSH host key. The bootstrap standardises the central proxy container name as `caddy`.
