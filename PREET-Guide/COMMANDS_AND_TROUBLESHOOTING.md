# Commands & First-Launch Troubleshooting

This reference covers practical commands understood by **HJ · PREET** and step-by-step solutions if first launch, voice capture, or desktop control is blocked by an operating-system setting.

---

## Everyday English Voice Command Reference

### Wake, Greetings & State
| Say This | What Happens |
| :--- | :--- |
| `"PREET ..."` | Wakes PREET from idle and executes your command |
| `"Good morning"` / `"Hello PREET"` | Natural time-aware greeting & opens follow-up window |
| `"Stop"` / `"Pause speaking"` | Immediately stops active speech or document reading |
| `"PREET shut down"` / `"Quit"` | Puts PREET into persistent paused mode until re-started in Settings |
| `"Start listening"` / Tap **🎙️** or `Space` | Forces immediate manual listening on desktop/mobile |

### Apps, Search & Numbered Selection
| Say This | What Happens |
| :--- | :--- |
| `"Open Safari"` / `"Open Chrome"` / `"Open Calculator"` | Launches or focuses the requested application |
| `"Open Chrome and search cyberpunk wallpaper"` | Opens browser, submits query, and displays **red `1..8` selection badges** over results |
| `"Open YouTube and play lo-fi beats"` | Searches YouTube and lets you pick by number (`"open 1"`) or plays directly |
| `"Show numbers"` / `"Open 3"` / `"Click 2"` | Labels clickable items on the active window in red or opens item `#N` |
| `"Close Chrome"` / `"Close this window"` | Closes the target app or active window directly |

### Media, Volume, Brightness & Navigation
| Say This | What Happens |
| :--- | :--- |
| `"Play"` / `"Pause"` / `"Next track"` / `"Previous"` | Controls active media globally without switching apps |
| `"Skip forward 10 seconds"` / `"Rewind 10 seconds"` | Seeks inside active video/audio playback |
| `"Volume up"` / `"Mute"` / `"Set brightness to 60%"` | Adjusts system audio or display brightness |
| `"Scroll down"` / `"Scroll up"` / `"More"` / `"Top"` | Scrolls the focused window or webpage |
| `"Type ..."` / `"Press Command C"` / `"Paste"` | Types dictated text or triggers standard OS shortcuts |

### Screen Reader, Reminders, Alarms & Brain
| Say This | What Happens |
| :--- | :--- |
| `"Read this"` / `"Continue"` / `"Restart"` | Reads the open PDF, webpage, or selection aloud with pause/resume memory |
| `"Set a reminder for tomorrow at 9 am check emails"` | Creates a scheduled persistent reminder |
| `"Set a reminder for Tuesday Dec 15 at 4:30 pm ..."` | Schedules specific weekday/date reminders |
| `"Set an alarm for 7:00 am"` | Creates a repeating or one-shot alarm alert |
| `"Take a note ..."` / `"Remember that ..."` | Saves persistent personal notes & offline memory |
| `"Remind me my work"` / `"Completed my work"` | Reviews or clears pending tasks |
| `"What is 15% of 2400"` / `"Convert 5 km to miles"` | Evaluates instant offline math & unit conversions |
| `"Show my system info"` / `"Scan downloads"` | Reports live CPU/RAM/storage/battery metrics or checks download safety |

### Desktop Mode & Mobile Companion (Platform-Specific)
| Say This | What Happens |
| :--- | :--- |
| `"Hide desktop icons"` / `"Show desktop"` *(macOS)* | Toggles desktop clutter visibility without hiding the Dock or open apps |
| `"Lock my screen"` / `"Take a screenshot"` | Locks workstation or captures screen cleanly |
| `"Turn on torch"` / `"Open camera"` / `"Clear notifications"` *(Android)* | Controls phone flashlight, camera, or active notifications |

---

## Troubleshooting First Launch & Voice Issues

### 1. macOS: App Won't Open / "Damaged" / "Unidentified Developer"
- **Why:** Fresh downloads from the internet receive a macOS Gatekeeper quarantine flag until approved.
- **Fix:** Inside the mounted `.dmg`, double-click **`Install-HJ-PREET.command`**, or right-click **`HJ-PREET.app` → Open** once and allow it under **System Settings → Privacy & Security**.

### 2. macOS: Voice Commands Not Heard or Can't Control Other Apps
- **Check Microphone & Speech Recognition:** Open **System Settings → Privacy & Security → Microphone** and **Speech Recognition**, and verify **HJ-PREET** is toggled **ON**.
- **Check Accessibility (Required for Clicking, Scrolling, Shortcuts & Number Badges):** Open **System Settings → Privacy & Security → Accessibility**, click **`+`** if needed, and enable **HJ-PREET**.
- **Offline Dictation Not Downloaded?** PREET now automatically falls back to standard macOS Speech Recognition if offline Apple dictation models are absent. Make sure the Mac microphone input isn't muted in Sound Settings.

### 3. macOS: "Setup Needed — Python 3 Runtime" Card Appears
- **Why:** Fresh Macs without Xcode Command Line Tools lack a working `python3` binary at the default stub path.
- **Fix:** Install Python 3 (`brew install python3`, `xcode-select --install`, or python.org installer) and click **Retry Launch** inside PREET — it automatically scans standard Apple Silicon, Intel, Framework, and system paths.

### 4. Windows: Mic Button Doesn't Listen or Actions Need Native Bridge
- **Runtime Requirement:** Ensure **Python 3.10+** is installed with **"Add python.exe to PATH"** checked during setup.
- **Launch via Setup:** Run `Setup-HJ-PREET.cmd` once so Windows creates the Desktop shortcut, firewall-free local binding, and fallback desktop controller.
- **Browser Mic Permission:** When the desktop interface opens, allow Microphone access when prompted, or tap the **🎙️** button once to grant Speech Recognition permission.

### 5. Android: APK Blocked on Install or Voice Stops After Onboarding
- **Allow Unknown Apps:** When tapping the `.apk`, open **Settings → Install unknown apps** for your file manager/browser and allow installation. If upgrading from an older preview, uninstall the older package first.
- **First-Launch Permissions:** Grant **Microphone** when the onboarding dialog opens — PREET will automatically begin listening as soon as permission is accepted. Enable **Accessibility** and **Modify System Settings** inside PREET Settings for screen lock, torch, and notification actions.
