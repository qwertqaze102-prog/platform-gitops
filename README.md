# platform-gitops

GitOps monorepo for a multi-environment application platform.

This repository is the source of truth for application workloads and platform components.
Changes are promoted through Git: `dev` → `stage` → `prod`.

## Layout

```text
apps/payments-api
apps/storefront-web
platform/namespaces
platform/ingress
platform/monitoring
environments/{dev,stage,prod}
bootstrap/root-app.yaml
docs/
```

## Validate

```bash
make validate
```

## Apply dev

```bash
kubectl apply -k environments/dev
```

## Promotion model
1. Merge to main (auto-sync dev)
2. Update image tags in stage overlay
3. After QA, update prod overlay
4. Rollback via git revert

## License
MIT
