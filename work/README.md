# My TV: TCL Smart TV Pro (G08), Android TV 14

Firmware `tcl9618-user 14 UTT2.250416.001 AU02`. Done on 25 October 2026.
Everything here is reversible. Nothing was uninstalled.

## What changed

| Part | Detail |
|---|---|
| Disabled packages | 30, listed in `debloat-applied.txt`. Groups: TCL promo and demo, telemetry and Android 14 ad services, TCL extras and TCL Live/Channel content, voice assistant (Google Assistant, Alexa, TCL Eva), stock launcher, setup wizard. |
| Kept on purpose | Chromecast, AirPlay, Miracast, TCL update service (`com.tcl.ttvs`), all streaming apps, Play Store, Play Services. |
| Launcher | `com.gathin.tvhome`, 7 dock slots: YouTube, Netflix, Stremio, Spotify, Prime Video, Disney+, Canal+. |
| Remote helper | `HomeKeyService` is on. Remote buttons work: Home, Input, Settings (keycode 83), YouTube (190), Netflix (4062), Prime Video (4099), Disney+ (4141), TV (4001 → HDMI 1). Held volume still ramps (tested). |
| Wi-Fi | The saved network "Xiaomi 13T Pro" was deleted when the setup wizard was disabled. Join it again in Settings if you need it. |
| Not changed | Private DNS (you chose to skip it), the display override (`wm size` shows 1920x1080 over a 3840x2160 panel; this was already set). |

Tested after one reboot: all 30 packages stayed disabled, Home opened the new launcher at power-on.

## Files

| File | Use |
|---|---|
| `restore-my-tv.ps1` | Undo everything. Enables all 30 packages and puts the stock Google TV home back. |
| `build-and-install-my-launcher.ps1` | Rebuild the launcher after you change `config.xml`, then install it. |
| `debloat-applied.txt` | The 30 packages. |
| `../backup/` | Package list, `getprop`, settings, and the recovery records. Keep it. |
| `android-sdk/` | Build tools downloaded for the launcher build. Delete it if you never rebuild. |

## Undo (all of it)

1. On the TV: Settings → Device Preferences → Developer options → turn on USB debugging and network debugging.
2. Run from `P:\source\CleanMyTV\cleanyourtv`:

```powershell
work\restore-my-tv.ps1 -TvHost <tv ip>
```

## Re-enable one app

```powershell
$env:TV_HOST = '<tv ip>'
tools\venv\Scripts\python.exe -I tools\tv.py "pm enable com.tcl.browser"
```

Take its name from `debloat-applied.txt`. The launcher also has an Apps section in its Settings panel.

## Change the dock order

1. Edit the `dock_apps` list in `launcher\app\src\main\res\values\config.xml`. One package per line, first line is the first slot.
2. Run `work\build-and-install-my-launcher.ps1 -TvHost <tv ip>`.

A faster way without a rebuild is a theme: `tools\theme.ps1` pushes a `config.json` (see `themes\README.md`).

## Change the wallpaper

Wallpapers come from a theme folder. Copy a folder from `themes\`, add your picture, and push it with `tools\theme.ps1`. The format is in `themes\README.md`.

## Keep in mind

- USB debugging is a risk on a shared network. Port 5555 has no password. Close it when you finish (see the end of the session notes).
- If the TV ever shows a black Home, run the restore script. It brings the stock launcher back.
