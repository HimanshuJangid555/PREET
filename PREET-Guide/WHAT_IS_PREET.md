# What Is HJ · PREET?

**HJ · PREET** is a personal, offline-first, privacy-focused multi-device virtual assistant and desktop companion. Instead of acting like a plain text chatbot or cloud-only smart speaker, PREET lives directly on the user's device as an interactive animated presence capable of understanding natural English voice commands, operating applications and media, managing reminders and alarms, reading open screens or documents aloud, and displaying real-time system health.

---

## Visual & Brand Identity

- **Brand Mark:** **HJ** monogram icon, splash branding, and installer identity.
- **Assistant Identity:** **PREET** — presented as an animated, photorealistic female virtual companion flanked by dual acoustic waveform bars that react dynamically during listening, thinking, and speaking states.
- **Voice Output:** Warm, clear natural female speech synthesis (`Samantha` / `Ava` / sweet English female voice profile), configurable through offline OS voice settings without interfering with background music playback.
- **Workspace Aesthetic:** Translucent dark glassmorphic interface with cyan/violet holographic highlights, subtle animated grid/aurora ambience, and zero unnecessary dashboard clutter in the main assistant window.

---

## Non-Negotiable Product Principles

1. **Zero Cloud Dependency for Core Actions:** No paid API keys, cloud accounts, or active internet connection are needed to issue core commands.
2. **Respect Hardware Limits:** Low RAM, CPU, storage, and battery footprint are mandatory. On entry-level systems (`<= 4.5 GB` RAM), PREET switches automatically to lightweight mode.
3. **Honest Execution & Reporting:** Every action is verified against live OS feedback. If a capability is unsupported or missing a permission on the current OS, PREET says so directly instead of pretending it succeeded.
4. **No Arbitrary Shell Execution:** Natural-language commands map strictly to typed, allowlisted, risk-checked system operations.
5. **Lock-Screen Privacy:** Whenever the host computer locks, desktop visual overlays and active microphone capture stop immediately.
6. **Zero Audio Ducking Interference:** Running PREET alongside Spotify, YouTube, or local media players must never degrade stereo music quality or forcibly lower system media volume.
7. **Closed-Source Distribution:** Only ready-to-install platform packages (`.dmg`, `.pkg`, Windows setup `.zip`, `.tar.gz`, and `.apk`) are shared publicly. Internal application logic and component layouts remain private.

---

## Supported Platforms & Capabilities Matrix

| Platform | Distribution Format | Primary Capabilities |
| :--- | :--- | :--- |
| **macOS (Apple Silicon & Intel)** | Dedicated `.dmg` & `.pkg` builds per architecture | Full animated desktop companion overlay, dot-formation login startup option, native speech/dictation + online fallback, OS app launch & shortcuts, Safari/Chrome tab & media controls, live red target-app result numbers, PDF/screen aloud reader, system hardware telemetry, desktop item visibility toggle. |
| **Windows 10 / 11** | Self-contained setup `.zip` (`Setup-HJ-PREET.cmd`) | Desktop shortcut & auto-start setup, browser & local Speech/TTS support, app/media/volume/brightness control, alarms/reminders/notes, real CPU/RAM/disk/battery telemetry, zero mandatory external build SDK required. |
| **Linux (X11 / Wayland desktop)** | Portable `.tar.gz` bundle (`install_preet_linux.sh`) | App menu launcher, local assistant web console, app/URL opening, volume/brightness/system telemetry, alarms/reminders/notes, natural speech interface. |
| **Android (8.0+)** | Native `.apk` installer | Voice companion, optional animated live wallpaper, flashlight/torch control, camera launch, device lock & call/notification awareness, accessibility & microphone permission wizard, clean dark companion UI. |

---

## Design Decisions & Evolution Context

If returning to develop or maintain future versions of HJ · PREET after clearing session history, keep these established UX decisions intact:

- **Default Identity Handling:** When no custom nickname is set, PREET detects the active OS account's first name (falling back gracefully to `Sir` / friendly greeting) rather than requiring repetitive manual identity gates.
- **No Unwanted Guest Prompts:** Personal everyday commands work immediately after first-launch permission setup; destructive or sensitive operations ask clearly before proceeding, while explicit window close commands act decisively.
- **Live System Info Fit:** CPU, RAM, GPU, storage, battery, and network cards scale cleanly within bounded containers without overflowing lines, and any local IP address stays masked (`Hidden (Protected)`) unless toggled visible with the eye button inside Settings.
- **Desktop Clutter Control:** A movable corner control button (`Show Desktop` / `Hide Desktop`) lets the user hide/reveal desktop files with a particle burst animation without disturbing the macOS Dock or open app windows.
- **Intentional Shutdown Persistence:** Saying `"PREET shut down"` / `"quit"` places PREET into an explicit stopped state that stays off across restarts until re-enabled inside Settings (distinct from normal background operation).
