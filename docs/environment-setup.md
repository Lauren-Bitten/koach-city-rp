# Environment setup

A dedicated workspace was created on a secondary Windows volume. The original drive letter is omitted for portability.

```text
<workspace>/
  Client/
    Launcher/
  Runner/
    VODKA/
  Server/
  Verification/
```

The four top-level folders were created with `New-Item`. Release archives were extracted with `Expand-Archive` only after checksum comparison. The two checksum manifests were stored separately to avoid overwriting each other. An empty `vodka-portable.txt` marker was created in the runner directory as documented by the developer. This prepares configuration only; it is not a sandbox or security boundary.

No suspicious installer was required for these steps. No execution or successful deployment was demonstrated.
