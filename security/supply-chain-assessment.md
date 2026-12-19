# Supply-chain assessment

Date: 2026-12-19

Workflow: identify developer release source; download archive and matching manifest; calculate SHA-256 locally; compare; extract without execution; inspect scripts and documentation; review executable reputation; record unresolved risks.

Sources used: [FasterMP releases](https://github.com/traidy2222/FasterMP/releases), [VODKA releases](https://github.com/skuza-oss/vodka/releases), local PowerShell output and user-observed VirusTotal reports. Source repository identity and release provenance were not independently authenticated beyond the observed download workflow. The manifest and archive share a distribution channel; a compromised publisher could replace both.

No reproducible build comparison, full source audit, runtime traffic capture or dynamic validation was performed. The earlier repack is excluded from the approved workflow.
