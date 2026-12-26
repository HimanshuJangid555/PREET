# HJ · PREET v2.0.0 — Personal Offline-First AI Assistant (macOS, Windows, Linux & Android)

**Created by [Himanshu Sharma (HJ)](https://github.com/HimanshuJangid555)** · Offline AI · Desktop Companion · Voice Assistant · Multi-Device Automation · Privacy-First

![Platforms](https://img.shields.io/badge/Platforms-macOS%20%7C%20Windows%20%7C%20Linux%20%7C%20Android%20%7C%20iOS-38bdf8?style=for-the-badge)
![Privacy](https://img.shields.io/badge/100%25%20Offline%20Core-Zero%20Cloud%20Required-4ade80?style=for-the-badge)
![Release](https://img.shields.io/badge/Release-v2.0.0-a78bfa?style=for-the-badge)

**HJ · PREET** is a fast, privacy-focused, offline-first personal AI desktop companion and multi-device assistant built for **macOS (Apple Silicon & Intel)**, **Windows 10/11**, **Linux**, and **Android** — requiring **zero internet, zero cloud accounts, and zero API keys** for core voice, reminder, alarm, search, and OS automation workflows.

---

## Direct One-Click Downloads (`v2.0.0`)

| Platform / Chip | Direct Release Download | Repository Package |
| :--- | :--- | :--- |
| **macOS — Apple Silicon (`M1 / M2 / M3 / M4`)** | [**Download `.dmg`**](https://github.com/HimanshuJangid555/PREET/releases/download/v2.0.0/HJ-PREET-2.0.0-macOS-AppleSilicon.dmg) · [`.pkg`](https://github.com/HimanshuJangid555/PREET/releases/download/v2.0.0/HJ-PREET-2.0.0-macOS-AppleSilicon.pkg) | [`macOS/Apple-Silicon/`](macOS/Apple-Silicon/) |
| **macOS — Intel (`x86_64`)** | [**Download `.dmg`**](https://github.com/HimanshuJangid555/PREET/releases/download/v2.0.0/HJ-PREET-2.0.0-macOS-Intel.dmg) · [`.pkg`](https://github.com/HimanshuJangid555/PREET/releases/download/v2.0.0/HJ-PREET-2.0.0-macOS-Intel.pkg) | [`macOS/Intel/`](macOS/Intel/) |
| **Windows 10 / 11 (`64-bit`)** | [**Download Windows Setup `.zip`**](https://github.com/HimanshuJangid555/PREET/releases/download/v2.0.0/HJ-PREET-2.0.0-Windows-Setup.zip) | [`Windows/`](Windows/) |
| **Android (`APK`, Android 8.0+)** | [**Download `.apk`**](https://github.com/HimanshuJangid555/PREET/releases/download/v2.0.0/HJ-PREET-Android-2.0.0.apk) | [`Android/`](Android/) |
| **Linux (`x86_64 / arm64`)** | [**Download `.tar.gz`**](https://github.com/HimanshuJangid555/PREET/releases/download/v2.0.0/HJ-PREET-2.0.0-Linux.tar.gz) | [`Linux/`](Linux/) |

> Browse all installers anytime on the [Releases page](https://github.com/HimanshuJangid555/PREET/releases).
>
> **How PREET Works (Complete Product & Continuity Guide):** Read [`PREET-Guide/`](PREET-Guide/README.md) ([What Is PREET](PREET-Guide/WHAT_IS_PREET.md) · [How It Works](PREET-Guide/HOW_IT_WORKS.md) · [Commands & Troubleshooting](PREET-Guide/COMMANDS_AND_TROUBLESHOOTING.md)) — closed-source overview with zero personal information.

---

## Fast 60-Second Installation Guide

### macOS (Apple Silicon M1–M4 & Intel)
1. Download the matching `.dmg` for your Mac (`AppleSilicon` or `Intel`) from the table above.
2. Open the `.dmg` and double-click **`Install-HJ-PREET.command`** (automatically removes macOS quarantine, installs `HJ-PREET.app` into `/Applications`, enables auto-start on login, and launches PREET).
   - *Manual alternative:* drag `HJ-PREET.app` into `Applications`, then allow it under **System Settings → Privacy & Security**.
3. When prompted, allow **Microphone**, **Speech Recognition**, and **Accessibility** (**System Settings → Privacy & Security → Accessibility → HJ-PREET**).

### Windows 10 / 11 (Zero Extra SDK Required)
1. Download [**HJ-PREET-2.0.0-Windows-Setup.zip**](https://github.com/HimanshuJangid555/PREET/releases/download/v2.0.0/HJ-PREET-2.0.0-Windows-Setup.zip) and extract it *(requires Python 3.10+ on `PATH`)*.
2. Double-click **`Setup-HJ-PREET.cmd`** — it configures auto-start, builds native .NET 8 helpers if installed (otherwise uses the built-in Python/Win32 bridge automatically), creates a **`HJ PREET`** Desktop shortcut, and launches PREET immediately.
3. Anytime later, open **`HJ PREET`** from your Desktop or run **`Start-HJ-PREET.cmd`**.

### Linux (Ubuntu / Debian / Arch / Fedora)
```bash
curl -LO https://github.com/HimanshuJangid555/PREET/releases/download/v2.0.0/HJ-PREET-2.0.0-Linux.tar.gz
tar -xzf HJ-PREET-2.0.0-Linux.tar.gz && cd HJ-PREET-2.0.0-Linux
./install_preet_linux.sh
```
*(Creates an App Menu launcher and opens `http://127.0.0.1:8765/`. Optional tools for X11 desktop automation: `xdotool`, `xdg-utils`, `nmcli`, `brightnessctl`.)*

### Android Phone (`APK`)
1. Uninstall any older preview build first, then download and tap **`HJ-PREET-Android-2.0.0.apk`**.
2. Enable **"Install unknown apps"** if asked, then grant **Microphone**, **Notifications**, **Accessibility**, and **Modify System Settings** inside PREET for voice commands, torch/camera control, notification clearing, and optional Live Wallpaper.

---

## Core Capabilities & Voice Commands

- **Living Desktop Companion:** Photorealistic animated **PREET** avatar with dual-side speaking wave visualizers, sweeping aurora/grid desktop effects, live auto-fit system telemetry cards (`CPU`, `RAM`, `GPU`, `Storage`, `Battery`, `Network`), and a movable floating button (`✦ Show Desktop` / `✦ Hide Desktop`) with full-screen blast animations on drop *(desktop wallpaper items only — keeps macOS Dock & open apps untouched)*.
- **Zero-Ducking Phantom-Free Voice Control:**
  - Acoustic RMS gate + pre-roll buffer + confidence & TTS-echo filtering prevents background noise from triggering accidental tab switches or apps, while keeping Spotify/YouTube stereo music at natural volume.
  - Wake-word protected when idle (`"PREET ..."`), with a `25s` hands-free follow-up window and 1-tap direct mic button (**🎙️** or `Space`).
- **Vivid RED Target-App Number Badges:** Say `"open safari and search for youtube and search lo-fi music"` or `"show numbers"` to display red clickable/sayable badges (`1..8`) directly on results inside Chrome/Safari or over target windows, then say `"open 2"`.
- **Smart Alarms, Weekday/Date Reminders & Pending Work Memory:**
  - `"Set a reminder for Tuesday December 15 at 4:30 pm submit project report"`
  - `"Set an alarm for 6:30 am"` · `"Remind me my work"` · `"Completed my work"` · `"Take a note ..."`
- **Screen / PDF Document Reader:** `"Read this"` · `"Stop"` · `"Continue"` · `"Restart"` (supports macOS Preview PDFs, Chrome/Safari pages, selected text, and clipboard).
- **Offline Brain, Memory & Privacy Shield:**
  - Persistent encrypted local memory (`"remember that ..."` / `"what did i tell you about ..."`), offline math, percentages (`"15% of 2400"`), unit conversions (`"convert 5 km to miles"`), and suspicious download scanner.
  - Masks your Local IP (`Hidden (Protected)`) by default with an **👁 View / 🙈 Hide** toggle in **Settings → User & Info**.
  - Optimized `"performance"` / `"lightweight_fast"` mode automatically activates on `<= 4.5 GB` RAM devices.

---

## Security & Privacy Architecture

- **100% Local Loopback Binding:** PREET Core runs strictly on your local loopback interface by default — zero telemetry, zero external API calls.
- **Typed Allowlisted Actions:** No arbitrary shell command generation from natural language; every action validates against strict typed capability schemas and risk policies.
- **Lock-Screen Privacy:** Desktop companion and voice capture pause immediately when macOS locks.

---

**Developed by [Himanshu Sharma (HJ)](https://github.com/HimanshuJangid555)**
