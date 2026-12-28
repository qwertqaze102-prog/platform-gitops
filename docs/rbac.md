# Argo CD Project & RBAC Boundaries

`bootstrap/project.yaml` defines the `platform` `AppProject` referenced by `platform-root` instead of the unrestricted `default` project.

- **Allowed source repository:** only `https://github.com/qwertqaze102-prog/platform-gitops.git`.
- **Allowed destination namespaces:** `commerce`, `monitoring`, `ingress-nginx` on the local cluster.
- **Cluster-scoped resources:** restricted to `Namespace` only.

Update `bootstrap/project.yaml` in the same pull request whenever adding a new platform namespace or cluster-scoped resource kind.
