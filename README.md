# Q-SYS Plugins (`Q-SYS-Plugins`)

Shared library of custom Q-SYS Designer `.qplug` Lua plugins for third-party AV devices, built for clean QRC / MCP integration.

## Q-SYS agentic suite

Four repos that together give AI agents the tools to build, manage and support a Q-SYS environment. They share the GitHub topic [`qsys-agentic-suite`](https://github.com/topics/qsys-agentic-suite).

| Repo | What it does |
|---|---|
| [`Q-SYS-MCP`](https://github.com/nomax12/Q-SYS-MCP) | MCP server for Q-SYS Cores: monitoring, diagnosis, safe remediation with rollback, and `.qplug` plugin authoring |
| [`av-network-mcp`](https://github.com/nomax12/av-network-mcp) | MCP server for the AV network: Dante, AES67/PTP, multicast/IGMP and NETGEAR AV switches |
| [`qsys-support-gateway`](https://github.com/nomax12/qsys-support-gateway) | Multi-tenant gateway for agentic helpdesk support (Freshservice first): sign-in, tenant mapping, permission tiers, approvals and audit |
| [`Q-SYS-Plugins`](https://github.com/nomax12/Q-SYS-Plugins) | Q-SYS Designer `.qplug` plugins for third-party devices, and the planned gateway connector plugin |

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

## Planned: support gateway connector plugin

For sites with no on-site host, a plugin on the Core itself could open an **outbound** WebSocket to [`qsys-support-gateway`](https://github.com/nomax12/qsys-support-gateway), so the client opens no inbound ports. It would:

- read and write only the components the site's gateway allowlist names (each needs **Script Access** `Script` or `All`; `External` is for QRC only and blocks Lua access through `Component.New()`);
- hold a per-site secret that is rotated on a schedule, and reconnect with backoff;
- report the previous value of every write so the gateway can audit and reverse it.

Whether this plugin or Q-SYS-MCP's on-site edge mode (its ROADMAP 5.16) comes first is decided in the gateway's edge-link record (its ROADMAP G0.6, `docs/adr/0001-edge-link.md`). It would live under `plugins/connectors/qsys-support-gateway/`. The proposed decision makes an on-site box the primary option and this plugin a fallback; see [`docs/adr/0001-edge-link.md`](https://github.com/nomax12/qsys-support-gateway/blob/main/docs/adr/0001-edge-link.md) in the gateway repo.

## License

[MIT](./LICENSE) © 2026 Noah Maxwell
