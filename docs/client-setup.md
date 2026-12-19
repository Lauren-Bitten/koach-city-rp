# Multiplayer client assessment

FasterMP (formerly SixM) was obtained as `SixM-Windows-Launcher.zip` from the developer release repository. Its SHA-256 matched the associated manifest. The archive contained `launcher.bat`, `Open Mods Folder.bat`, `README.txt`, and `sixm-launcher.exe`.

The README describes a multiplayer layer requiring an existing compatible runner and authorized game files. It claims signed updates, backups of modified files and automatic placement of mod DLLs. These claims have not been independently verified. The startup batch file was inspected without execution; see [analysis](../security/fastermp-analysis.md).

Status: extracted and screened, not launched. No account or server connection tested.
