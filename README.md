# Mainuddin Talukdar portfolio

A fast holding page for `mainuddintalukdar.cloud`, packaged as an unprivileged Docker container and deployed through a tested GitHub Actions pipeline.

## Local checks

Use Node 24, then run:

```sh
npm ci
npm test
npm run lint
npm run build
docker build -t mainuddin-portfolio:local .
```

Deployment architecture and operational decisions are recorded in `docs/decisions.md`.
