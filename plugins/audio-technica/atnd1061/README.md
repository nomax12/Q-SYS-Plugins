# Audio-Technica ATND1061 Q-SYS Plugin

Custom Q-SYS `.qplug` plugin for the **Audio-Technica ATND1061** (ATND1061DAN / ATND1061LK) Beamforming Ceiling Array Microphone over TCP IP Control.

## Network & Transport
- **Protocol:** TCP (ASCII, `CR` / `\r` terminated)
- **Default Port:** `17300` (use the mic's **Control/Web NIC** IP, not the Dante audio NIC IP)
- **Device-Side Requirement:** In **Audio-Technica Digital Microphone Manager (DMM)**, verify **IP Control** is enabled on port `17300` and **IP Control Notifications** is toggled **ON**.

## Exposed Controls (QRC / MCP Friendly)
| Control | Type | Command / Poll | Notes |
|---|---|---|---|
| `Mute` | Toggle Button | `s_mute O 0000 00 NC 1/0` (`g_mute`) | Global microphone mute with live feedback |
| `Preset1`–`Preset4` | Trigger Buttons | `CALLP S 0000 00 NC 1..4` | Recalls stored ATND1061 presets 1–4 |
| `DeviceID` | Text | `g_deviceid O 0000 00 NC` | Heartbeat / Device ID readout |
| `LEDStatus` | Text | `g_led O 0000 00 NC` | Live LED ring state readout |
| `OutputMuteStatus` | Text | `g_output_mute O 0000 00 NC 0,0` | Output channel mute status |

## Q-SYS Designer Setup
1. Run `.\scripts\install-plugins.ps1` from the repo root.
2. Restart/refresh Q-SYS Designer and drag **Audio-Technica → ATND1061 Ceiling Array** onto your schematic.
3. Set **IP Address** to the mic's Control NIC IP (e.g. `192.168.50.126`), **Port** `17300`.
4. Set **Code Name** (e.g. `GEM-ATND1061`) and **Script Access = `External`** (or `All`), then **Save to Core & Run**.
