# Runtime dependency script review

Reviewed `scripts/get-runtimes.ps1` as text on 2026-12-19, without executing it.

| Observation | Interpretation |
|---|---|
| Pinned SHA-256 hashes for archives and files | Detects mismatches against script-defined expectations |
| Authenticode validation for designated publisher DLLs | Checks signature validity and certificate subject |
| HTTPS URLs; curl restricts protocols and redirects to HTTPS | Reduces transport risk; fallback uses Invoke-WebRequest |
| Temporary staging and verification before copying | Avoids installing files that fail the implemented checks |
| Guarded cleanup and TLS restoration | Limits leftover temporary files and restores session setting |
| Optional third-party components without signer requirement | Additional supply-chain risk |

The script lists Microsoft D3D12, NVIDIA DLSS/Streamline, AMD FidelityFX, Intel XeSS, SDL3 and optional third-party graphics components. No Defender-disabling or encoded PowerShell commands were observed. It can replace existing files and make network requests if executed. The script-defined hashes, publisher URLs, compiled binaries and actual runtime behavior have not been independently verified. No dependencies were installed as part of this review.
