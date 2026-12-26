# How HJ · PREET Works

This document explains the operational flow of **HJ · PREET** from the moment a device boots or the app launches through voice capture, intent understanding, verified execution, and persistent user state — without exposing internal source files or code components.

---

## 1. Startup & First-Launch Lifecycle

```text
Device Power-On / App Launch
        │
        ▼
  Local Core Readiness Check (loopback-only local service)
        │
        ├─► Missing local runtime on desktop? ──► Clean recovery card + one-click Retry
        │
        ▼
  First-Launch Onboarding Check
        ├─► First time on device: Ask Microphone, Accessibility & System Control permissions
        │                          with clear reasons + Allow / Skip choices
        └─► Already configured: Play subtle startup animation, greet user by time of day,
                                report real device connection status honestly
```

### Automatic Platform Adaptation at Launch
- **macOS:** Locates available system or user-installed Python runtimes cleanly before rendering the assistant window, initializes native speech recognition (preferring on-device assets and falling back automatically to standard macOS recognition if offline assets are not downloaded yet), and keeps the companion isolated from lock-screen surfaces.
- **Windows:** Starts the local orchestrator silently in the background via the installed Desktop shortcut or startup registration, routes execution through native desktop helpers when installed or built-in Windows bridges otherwise, and uses interactive browser/OS speech APIs immediately without extra dependencies.
- **Linux:** Registers an application launcher entry, verifies runtime availability, and opens the responsive companion interface bound strictly to local loopback.
- **Android:** Requests runtime `RECORD_AUDIO` and system permissions cleanly on launch, automatically activates voice listening once granted, and supports optional animated wallpaper mode alongside the main companion view.

---

## 2. Voice Capture & Anti-Phantom Speech Pipeline

To eliminate false triggers from room noise or self-echo while keeping responsiveness crisp:

1. **Acoustic Noise & Echo Gate:** Incoming microphone frames pass an RMS energy threshold check. Spoken commands are suppressed during PREET's own speech playback (`TTS`) plus a short cooldown window so PREET does not hear itself.
2. **Multi-Word Confidence Bypass:** Genuine spoken commands containing two or more recognized words at sufficient confidence bypass strict frame counters so external headsets and quiet microphones still register reliably.
3. **Wake-Word & Follow-Up Window:**
   - When idle, PREET waits for `"PREET ..."` (e.g., `"PREET open Spotify"` or `"PREET set an alarm"`).
   - Once awakened (or after tapping the mic button), PREET keeps a generous hands-free follow-up window active (`25–60 seconds` depending on surface) so follow-up commands like `"scroll down"`, `"open 2"`, or `"play"` work naturally without repeating the wake phrase every sentence.
   - Basic conversational greetings (`"Good morning"`, `"How are you"`, `"Who created you"`) respond naturally and keep conversation continuity alive.

---

## 3. Command Understanding & Verified Execution

```text
Voice / Typed Input
      │
      ▼
1. Normalize & Context Resolution
   (resolves pronouns like "it", "that", numbered choices, active browser/reader context)
      │
      ▼
2. Deterministic Rule Parser  ──► High-speed offline handling for 50+ everyday intents
      │                            (apps, media, sliders, shortcuts, timers, math, memory)
      ▼
3. Capability & Permission Check
   (verifies target OS supports the action and user granted required OS permission)
      │
      ▼
4. Policy / Risk Check
   (high-impact destructive actions require confirmation; window close & normal tasks run smoothly)
      │
      ▼
5. Platform Execution & Real Verification
   (only claims success after the target OS confirms the action occurred)
```

---

## 4. Key Interactive Workflows

### A. Cross-Application Result Numbering (`1..8` Red Badges)
- Saying `"open Chrome and search lo-fi music"` or `"open YouTube and search ..."`:
  1. Launches and focuses the target browser/application.
  2. Executes the search directly inside that application.
  3. Overlays high-contrast **red numbered badges (`1..8`)** directly over matching results inside the active target browser/window rather than trapping results only inside PREET's own window.
  4. Saying `"open 2"` or `"select number 3"` clicks/opens that exact numbered item.

### B. Sticky Directional & Slider Control
- Saying `"scroll down"`, `"scroll up"`, `"volume up"`, or `"brightness down"` once establishes context, allowing short rapid follow-ups like `"more"`, `"down"`, `"up"`, or `"little louder"` without repeating the full command phrase.
- Supported globally across active windows for `play`, `pause`, `next`, `previous`, `skip forward 10 seconds`, `skip back 10 seconds`, `copy`, `paste`, `undo`, `select all`, and custom keyboard shortcuts (`"press ctrl c"` / `"press cmd c"`).

### C. Live Screen & PDF Aloud Reader
- Saying `"read this"` or `"speak this"` inspects the active frontmost PDF viewer (`Preview` / document window), browser page, selected text, or clipboard, segments the text into clean spoken sentences, and tracks the current reading position:
  - **`Stop`** pauses playback immediately and remembers the exact sentence index.
  - **`Continue`** resumes right where PREET stopped.
  - **`Restart`** starts reading from sentence 1 again.

### D. Smart Alarms, Date/Weekday Reminders & Pending Work Memory
- Supports relative timers (`"remind me in 15 minutes"`), explicit dates & times (`"set a reminder for Tuesday December 15 at 4:30 pm submit project"`), recurring daily alarms (`"set an alarm for 6:30 am"`), and unstructured pending-task tracking (`"remind me my work"` / `"completed my work"`).
- Stored persistently in an encrypted/local database so pending items are remembered across app restarts and proactively surfaced until marked completed.

### E. Portable Memory & Low-Resource Scaling
- **Memory Retention:** User facts (`"remember that my favorite editor is VS Code"`), notes, preferences, and pending tasks are saved locally so reinstalls or version upgrades preserve continuity without needing cloud sync.
- **Hardware Safety:** Automatic memory telemetry checks trigger lightweight animations and conservative background polling on `<= 4.5 GB` RAM machines, while a built-in download hygiene scan alerts the user if suspicious disguised executables appear in common download folders.
