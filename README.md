# Koach City RP

A personal gaming infrastructure and DevSecOps learning project focused on software supply-chain verification, secure deployment planning, server administration and future roleplay development.

**Status (2026-12-19):** Preliminary client and runner assessment completed. No game, runner, multiplayer client or server execution has been validated. Deployment is blocked by the absence of a trusted, authorized compatible base game.

## What I accomplished

- Assessed my Windows gaming laptop against the published requirements.
- Created a dedicated PowerShell-managed workspace.
- Retrieved FasterMP and VODKA release archives from their respective developer repositories and matched their published SHA-256 checksums.
- Reviewed the extracted launcher batch file and runtime dependency downloader without executing them.
- Compared VirusTotal results and documented remaining supply-chain risks.

| Component | Integrity | Reputation screening |
|---|---|---|
| FasterMP launcher archive | Match | Launcher executable: 0/65 |
| VODKA v0.8.1 archive | Match | Launcher: 1/67; runner: 0/68 |
| Base game | Unresolved | Not cleared |

A checksum match verifies consistency with the published manifest, not publisher trust or software safety. Antivirus results are point-in-time observations, not proof of benign behavior.

## Documentation

- [Hardware assessment](docs/hardware-assessment.md)
- [Environment setup](docs/environment-setup.md)
- [Client assessment](docs/client-setup.md)
- [Runner assessment](docs/runner-setup.md)
- [Supply-chain assessment](security/supply-chain-assessment.md)
- [FasterMP analysis](security/fastermp-analysis.md)
- [VODKA analysis](security/vodka-analysis.md)
- [Runtime script review](security/runtime-script-analysis.md)
- [Risk assessment](security/risk-assessment.md)
- [Hash evidence](security/hash-verification.csv)
- [Roadmap](docs/project-roadmap.md)
- [Server plan](server/README.md)
- [Evidence handling](evidence/README.md)

## PowerShell utilities

The [workspace script](scripts/create-workspace.ps1) creates a configurable folder layout. The [verification script](scripts/verify-downloads.ps1) compares local archive hashes with the two supplied manifests. Both are original helper scripts; execution testing of these packaged versions is pending. Equivalent manual commands were successfully used during the investigation.

## Related project

My separate repository, `gta-vi-repack-security-analysis`, documents the earlier investigation of an untrusted installer. This project records a separate software acquisition and infrastructure planning workflow, not a clearance of that installer.

## Disclaimer

Independent educational project, not affiliated with Rockstar Games or the tool developers. No game assets, executable samples, credentials, or third-party binaries are distributed here. Use only authorized software. No live server or successful gameplay is claimed.
