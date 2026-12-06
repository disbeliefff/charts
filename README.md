# Homelab Helm Charts

Reusable Helm charts built for a personal single-node k3s homelab managed with FluxCD.

These charts are generic and contain no cluster-specific domains, secrets, or storage classes; environment configuration is supplied via `HelmRelease` values.

## Charts

| Chart | Version | App Version | Purpose |
| --- | --- | --- | --- |
| `charts/opencloud` | `0.1.1` | `7.2.5` | Single-node OpenCloud (`Deployment`, PVC, ConfigMap for `configFiles`, optional `Ingress`) |
| `charts/buildkit` | `0.1.0` | `v0.35.1-rootless` | Rootless BuildKit daemon with optional `cert-manager` mTLS certificates and persistent cache |
| `charts/forgejo-runner` | `0.1.0` | `12.13.3` | Forgejo Actions runner using a native Kubernetes `docker:dind` sidecar and `token_url` secret mounts |

## Usage with Flux

```yaml
apiVersion: source.toolkit.fluxcd.io/v1
kind: GitRepository
metadata:
  name: charts
  namespace: flux-system
spec:
  interval: 5m
  url: https://github.com/disbeliefff/charts.git
  ref:
    branch: main
---
apiVersion: helm.toolkit.fluxcd.io/v2
kind: HelmRelease
metadata:
  name: opencloud
  namespace: opencloud
spec:
  interval: 5m
  chart:
    spec:
      chart: ./charts/opencloud
      reconcileStrategy: Revision
      sourceRef:
        kind: GitRepository
        name: charts
        namespace: flux-system
```

## Validation

```sh
helm lint charts/*
```

## Notes

- Mirror of the primary repository hosted on a private Forgejo instance.
- Charts target Kubernetes `>= 1.29` (native sidecar containers) and assume external secret management (e.g. SOPS) and ingress/TLS controllers where applicable.
