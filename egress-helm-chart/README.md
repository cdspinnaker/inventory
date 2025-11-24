# istio-egress-chart

Helm chart that creates Istio ServiceEntry, DestinationRule and AuthorizationPolicy resources for an `istio-egress` namespace.

Usage

1. Edit `values.yaml` or pass `--set` values to define `egress.entries`.
2. Install into your chart repo scope and run:

```bash
helm install istio-egress ./egress-helm-chart -n istio-system --create-namespace
```

values.yaml example

```yaml
egress:
  targetNamespace: istio-egress
  entries:
    - nameSuffix: team-a-api
      namespace: team-a
      host: api.external.example
      port: 443
      protocol: TLS
      mode: mtls
```

Notes
- Resources are created in `egress.targetNamespace` (default: `istio-egress`).
- Resource names use the pattern `istio-egress-<source-namespace>-<nameSuffix>-<type>` to avoid collisions.
- The `AuthorizationPolicy` generated allows only callers from the configured `namespace` to use the egress entry; adjust to your security model as needed.
- DestinationRule sets TLS mode to `ISTIO_MUTUAL` when `mode: mtls`, `SIMPLE` when `mode: tls`, otherwise no TLS section is added.
- This chart assumes an Istio ambient/ambient-mesh installation; additional ambient-specific labels or settings can be added to the chart values if required.
