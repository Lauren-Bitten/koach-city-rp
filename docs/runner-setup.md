# Compatibility runner assessment

VODKA v0.8.1 was retrieved as `vodka-win64.zip`. The published SHA-256 matched the local archive. The portable ZIP was chosen instead of the installer to permit inspection before execution.

The extracted package contained two executables, documentation, license notices, shader resources, Linux scripts and `scripts/get-runtimes.ps1`. The portable configuration marker was created. The developer README identifies Direct3D 12 Agility SDK as a requirement and describes additional optional runtimes.

Status: extracted, documentation reviewed and preliminary reputation screening completed. Runtime downloads and execution were not performed. See [runtime review](../security/runtime-script-analysis.md).
