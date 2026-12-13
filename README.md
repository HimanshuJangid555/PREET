# HJ · PREET v2.0.0 — Personal Offline-First Multi-Device AI Assistant

**Made by Himanshu Sharma (HJ)** · [GitHub Profile](https://github.com/HimanshuJangid555)

PREET is an offline-first, privacy-focused multi-device desktop and mobile assistant with a photorealistic animated companion, zero-ducking continuous voice control, in-app browser result badges, screen/PDF reading, live OS permission verification, zero-IP exposure security UI, and native platform agents.

---

## Folder Structure & Platform Releases (`releases/`)

Every platform and chip architecture has its own dedicated folder:

| Platform / Arch | Release Folder | Included Packages / Files |
| :--- | :--- | :--- |
| **macOS (Intel `x86_64`)** | [`releases/macOS/Intel/`](releases/macOS/Intel/) | `HJ-PREET-2.0.0-macOS-Intel.dmg`, `HJ-PREET-2.0.0-macOS-Intel.pkg` |
| **macOS (Apple Silicon `arm64` M1–M4)** | [`releases/macOS/Apple-Silicon/`](releases/macOS/Apple-Silicon/) | `HJ-PREET-2.0.0-macOS-AppleSilicon.dmg`, `HJ-PREET-2.0.0-macOS-AppleSilicon.pkg` |
| **Android** | [`releases/Android/`](releases/Android/) | `HJ-PREET-Android-2.0.0.apk` (signed & aligned APK) |
| **Windows** | [`releases/Windows/`](releases/Windows/) | `HJ-PREET-2.0.0-Windows-Setup.zip`, `Setup-HJ-PREET.cmd`, `Start-HJ-PREET.cmd`, `build_windows_exe.ps1`, `HJ-PREET-Setup.iss`, `install_preet_windows.ps1`, `start_preet_windows.ps1` |
| **Linux** | [`releases/Linux/`](releases/Linux/) | `HJ-PREET-2.0.0-Linux.tar.gz`, `preet-agent.service` (systemd unit) |
| **iOS / iPadOS** | [`releases/iOS-iPadOS/`](releases/iOS-iPadOS/) | Swift Package (`Package.swift`) & Shortcuts companion sources |

---

## Key Architecture & Features

- **Central PREET Core (`core-backend/`):** Python 3 stdlib HTTP/SQLite/FTS5 orchestrator (`127.0.0.1:8765`), strict allowlisted `TypedAction` planner (zero arbitrary AI shell execution), persistent Owner profile vault, and zero-cloud operation.
- **Photorealistic Animated Companion (`desktop-app/standalone/`):** Clean, undistorted DSLR-quality **PREET** avatar styled from your `HJ` techwear character, paired with dual-side multi-line holographic speaking waves, large sweeping desktop aurora/grid/orbital energy effects, permanent Live Desktop Info widgets, automatic startup desktop-app hiding (`"show desktop apps"` / `"hide desktop apps"`), and a directly draggable desktop toggle button (`dockButtonWindow`) with massive shockwave blast animation on drop *(desktop/web only; mobile keeps scrollable companion cards)*.
- **Hidden System Info & Eye (`👁`) Reveal (`Settings → User & Info`):** Masks Local IP (`Hidden (Protected)`) by default, with an **👁 View / 🙈 Hide** button right beside IP Address and Full System Details.
- **High-Potential Offline Brain, Alarms, Reminders & Low-End Optimizer:** Supports exact weekday/month/date/time reminders (`"Tuesday December 15 at 4:30 pm"`), alarms (`"set an alarm for 6:30 am"`), persistent uncompleted-work re-reminders (`"remind me my work"` / `"completed my work"`), daily tasks/notes, offline percentages & unit conversions, pure-Python adaptive WAV high-pass noise gating (`SpeechEngineService`), and auto-tuning `"lightweight_fast"` / `"performance"` mode for low-RAM devices.
- **Zero-Ducking Phantom-Free Voice & Sweet Female Voice:**
  - Clean `AVAudioEngine` acoustic speech-energy + confidence + echo gating prevents background noise/TTS echo from triggering unintended commands or tab switches, while keeping Spotify/YouTube playback stereo untouched.
  - Background mic requires saying `"PREET ..."` after idle (with an 18-second hands-free follow-up window), while clicking **🎙️ Mic** (or Spacebar) takes direct commands immediately.
- **Vivid RED Target-App Number Badges (`1`, `2`, `3`...):**
  - Search YouTube or Google (`"open safari and search for youtube and search ..."` or `"show numbers"`) and PREET renders bright **RED** clickable/sayable numbered badges directly inside the active Chrome/Safari page or over the target app window via Accessibility (`PreetRedBadgeOverlayView`) — without cluttering PREET's own app window.
- **Screen / PDF / Document Reader (`"read this"` / `"stop"` / `"continue"` / `"restart"`):**
  - Reads open PDFs in macOS Preview (`PDFKit`), Chrome/Safari pages, Accessibility selections, or Clipboard aloud sentence-by-sentence.
  - Say `"stop"` to pause at the exact sentence, `"continue"` to resume right where you left off, or `"restart"` to read from the beginning.
- **Exact Permission Paths & Reliable Auto-Start:**
  - Automatically opens exact macOS Privacy panes (`Privacy_Accessibility`, `Privacy_ScreenCapture`, `Privacy_Microphone`, `Privacy_Camera`) and reveals `HJ-PREET.app` in Finder when permissions are needed.
  - Uses modern `launchctl bootout` + `launchctl bootstrap gui/<uid>` for login auto-start (no deprecated `Load failed: 5` error).
- **Clean 4-Card Settings Hub (`⚙️ Settings` → `← Back`):** `User & Info`, `Voice & History`, `Permissions`, and `Power & Devices`.
- **Android App & Pure Live Wallpaper (`device-agents/android/`):** Animated living PREET hero view, clipboard document reader (`read this` / `stop` / `continue` / `restart`), `PreetAccessibilityService` touch swipes & screen lock, Notification clearing, Torch/Camera control, and pure Live Wallpaper.

---

## Installation & Quick Start

- **macOS (Apple Silicon / Intel):** Open matching `.dmg`, drag `HJ-PREET.app` to `Applications` (or run `Install-HJ-PREET.command`), and grant Microphone, Speech Recognition, and Accessibility when opened.
- **Android:** Uninstall any older preview build first, install `HJ-PREET-Android-2.0.0.apk`, allow **Accessibility** & **Modify System Settings**, and optionally enable **Live Wallpaper**.
- **Linux:** `tar -xzf releases/Linux/HJ-PREET-2.0.0-Linux.tar.gz && cd HJ-PREET-2.0.0-Linux && ./start_preet_linux.sh`.
- **Windows:** Extract `releases/Windows/HJ-PREET-2.0.0-Windows-Setup.zip`, ensure Python 3.10+ (`PATH`) + `.NET 8 SDK` (optional for `build_windows_exe.ps1`), and run `Setup-HJ-PREET.cmd`.

---

## Running Tests

```bash
python3 -m unittest discover -s tests -p "test_*.py" -v
```

---

**Made by Himanshu Sharma (HJ)**
