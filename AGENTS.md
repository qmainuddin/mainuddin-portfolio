# Engineering agent instructions

## Product and environment

- This repository owns the portfolio at `https://mainuddintalukdar.cloud`.
- Production is a Docker workload on the external network `stack`, behind the existing central Caddy proxy.
- Never change DNS or disturb unrelated services on `srv1702496.hstgr.cloud`.
- Production changes happen only through the repository workflow. Do not hand-edit production.

## Required workflow

1. Read `docs/decisions.md` before changing architecture or deployment.
2. Keep changes small and tested. Run `npm test`, `npm run lint`, `npm run build`, and a container health check.
3. Never commit secrets, private keys, tokens or production `.env` files.
4. Use the non-root `deploy` account for routine releases. Root is bootstrap-only.
5. Ask for explicit approval before server, secret, live-site or destructive changes. State downtime, blast radius and rollback.
6. Commit and push only after checks pass. A failed check blocks deployment.
7. Record meaningful architecture or operational decisions in `docs/decisions.md`.

## Engineering standards

- Prefer simple, observable and reversible designs over speculative abstraction.
- Treat user input and CI metadata as untrusted. Quote shell variables and pin production inputs.
- Keep the app container unprivileged and do not publish its port on the host.
- Preserve accessibility, responsive behaviour, semantic HTML and reduced-motion support.
- Challenge insecure, costly or unreliable requests before acting, and propose a safer alternative.
