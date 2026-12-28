# platform-gitops

[![validate](https://github.com/qwertqaze102-prog/platform-gitops/actions/workflows/validate.yml/badge.svg)](https://github.com/qwertqaze102-prog/platform-gitops/actions/workflows/validate.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-10b981?style=flat-square)](./LICENSE)
![Kustomize](https://img.shields.io/badge/Kustomize-v5.4-38bdf8?style=flat-square)

GitOps monorepo acting as the single source of truth for multi-environment Kubernetes workloads and shared platform components. Changes move progressively through Git: `dev` → `stage` → `prod`.

## Promotion Flow

```mermaid
flowchart LR
    PR["Pull Request"] --> CI["CI: kustomize build<br/>dev / stage / prod"]
    CI --> DEV["environments/dev<br/>1 replica · auto-sync"]
    DEV --> STAGE["environments/stage<br/>2 replicas · rc tag"]
    STAGE --> PROD["environments/prod<br/>3 replicas · release tag"]
    PROD -.->|"git revert"| ROLLBACK["Rollback"]
```

## Repository Layout

```text
apps/
  payments-api/base/      # Deployment, Service, ServiceAccount, NetworkPolicy
  storefront-web/base/    # Deployment, Service, ServiceAccount, NetworkPolicy
platform/
  namespaces/             # commerce (restricted PSS), platform-monitoring, ingress-nginx
  ingress/                # NGINX Ingress + cert-manager TLS
  monitoring/             # Prometheus Operator ServiceMonitor
environments/
  dev/                    # 1 replica, 1.4.2-dev
  stage/                  # 2 replicas, 1.4.2-rc.1
  prod/                   # 3 replicas, 1.4.2
bootstrap/
  root-app.yaml           # Argo CD app-of-apps entrypoint
docs/
  promotion.md
  incident-rollback.md
```

## Validate

```bash
make validate
```

## Apply (dev)

```bash
kubectl apply -k environments/dev
```

## Promotion Model

1. Merge to `main` (auto-sync `dev`).
2. Promote image tags in `environments/stage/kustomization.yaml`.
3. After QA verification, update `environments/prod/kustomization.yaml`.
4. Roll back cleanly via `git revert` — see [docs/incident-rollback.md](./docs/incident-rollback.md) and [docs/promotion.md](./docs/promotion.md).

## Related

Part of the **[devops-portfolio-hub](https://github.com/qwertqaze102-prog/devops-portfolio-hub)** engineering suite.

## License

[MIT](./LICENSE)
