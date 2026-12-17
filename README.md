# Q-SYS Plugins (`Q-SYS-Plugins`)

Shared library of custom Q-SYS Designer `.qplug` Lua plugins for third-party AV devices, built for clean QRC / MCP integration.

## Repository Structure

```text
Q-SYS-Plugins/
├── plugins/
│   └── <manufacturer>/
│       └── <model>/
│           ├── <Manufacturer>_<Model>.qplug
│           └── README.md          # Transport, port, setup notes & exposed controls
├── scripts/
│   └── install-plugins.ps1        # Copies all .qplug files into Q-SYS Designer Plugins folder
└── README.md
```

## Plugin Catalog

| Manufacturer | Model | Transport | Path | Notes |
|---|---|---|---|---|
| Audio-Technica | ATND1061 | TCP `17300` | [AudioTechnica_ATND1061.qplug](plugins/audio-technica/atnd1061/AudioTechnica_ATND1061.qplug) | Ceiling array mic: mute, presets 1–4, LED/device telemetry |

## Quick Install (Windows / Q-SYS Designer)

Run from PowerShell to copy every `.qplug` in this repo into `%USERPROFILE%\Documents\QSC\Q-Sys Designer\Plugins\`:

```powershell
.\scripts\install-plugins.ps1
```

Then restart (or refresh) **Q-SYS Designer**, drag the plugin from **User Plugins** onto your schematic, set:
- **Code Name:** exact device name (e.g., `GEM-ATND1061`)
- **Script Access:** `External` (or `All`)

and click **File → Save to Core & Run**.

## Adding a New Plugin

1. Create `plugins/<manufacturer>/<model>/` (lowercase kebab-case folder names).
2. Place `<Manufacturer>_<Model>.qplug` and a short `README.md` documenting default port, protocol, required device-side settings, and exposed controls.
3. Validate with `qsys_validate_qplug` (via `Q-SYS-MCP`) before committing.
4. Add a row to the **Plugin Catalog** table above.
