# VODKA v0.8.1 analysis

| Executable | VirusTotal result (2026-12-19) |
|---|---|
| vodka-launcher.exe | 1/67; Trapmine `Malicious.moderate.ml.score` |
| vodka.exe | 0/68 |

CrowdStrike Falcon showed undetected for both in the supplied screenshots. The single machine-learning detection could be a false positive; it was not independently resolved. The archive checksum matched the published manifest. No executable signature check or dynamic analysis was documented.

Disposition: preliminary screening only; no safety clearance.
