# Smart RAM Guardian

A Windows memory-monitoring and cleanup utility built with PowerShell and WinForms. It monitors RAM usage, tracks top memory-consuming processes, detects sustained growth patterns, provides controlled working-set cleanup, auto-clean thresholds, system-tray monitoring, and CSV reporting.

## One-click launch

**Double-click `START_RAM_Guardian.vbs`.**

This is the recommended launcher for the competition package. It starts Windows PowerShell in STA mode (required by WinForms) and hides only the PowerShell console window.

A second launcher, `START_RAM_Guardian.bat`, is included for troubleshooting. If something fails, it keeps the console open so the PowerShell error can be read.

You can also right-click `RAM_Guardian.ps1` and choose **Run with PowerShell**.

## Features

- Live RAM usage chart drawn with GDI+; no external charting library
- Top-5 process table refreshed every 2 seconds
- Sustained-memory-growth heuristic for potential leak candidates
- Controlled per-process working-set cleanup with success/denied/failed reporting
- Administrator status indicator
- Optional automatic cleanup above a configurable threshold
- System-tray monitoring
- CSV export of cleanup events and leak alerts
- Arabic right-to-left interface
- Single PowerShell script with no external runtime dependencies

## How it works

| Component | API / Technique |
|---|---|
| System memory stats | `GlobalMemoryStatusEx` from `kernel32.dll` |
| Memory trimming | `EmptyWorkingSet` from `psapi.dll` |
| Live chart | Custom GDI+ drawing on a WinForms panel |
| Leak heuristic | Rolling `WorkingSet64` history; monotonic growth above relative and absolute thresholds |
| Background monitoring | WinForms `Timer` + `NotifyIcon` |
| Launch | `START_RAM_Guardian.vbs` starts PowerShell with `-STA` and a hidden console |

## Safety and limitations

Windows already manages memory aggressively. Reducing a process working set does not guarantee a permanent performance improvement; pages can be loaded again later. The leak detector is a lightweight trend heuristic, not a full memory-profiler replacement.

The cleanup action does **not** terminate processes, delete files, or modify the registry. Protected or restricted processes can refuse the requested working-set trim.

The application deliberately skips PID 0, PID 4, and its own process.

Some games and anti-cheat systems can treat process-memory operations as suspicious. Use the cleanup feature carefully with protected games.

## Requirements

- Windows 10 or Windows 11
- Windows PowerShell 5.1+ (included with Windows)

## If Windows blocks the script

Unsigned PowerShell scripts downloaded from the internet can be marked with a security warning. If necessary, right-click the `.ps1` file, open **Properties**, and choose **Unblock**. You can also run:

```powershell
Unblock-File .\RAM_Guardian.ps1
```

## Administrator mode

The program works without elevation, but some processes may reject working-set cleanup. For the best cleanup coverage, launch PowerShell or the launcher with administrator privileges.

## Project structure

```text
Smart_RAM_Guardian_Competition/
├── START_RAM_Guardian.vbs   # Recommended one-click launcher
├── START_RAM_Guardian.bat   # Troubleshooting launcher
├── RAM_Guardian.ps1         # Application source
├── README.md
└── LICENSE
```

## License

MIT — see `LICENSE`.

## Author

Saif Ali Alanazi

## Final v2 launch notes
- For normal double-click launch, use `START_RAM_Guardian.vbs`.
- For visible diagnostics, use `START_RAM_Guardian.bat`.
- For elevated cleanup permissions, use `START_AS_ADMIN.bat`.
- The PowerShell source is saved as UTF-8 with BOM for reliable Arabic text handling in Windows PowerShell 5.1.
