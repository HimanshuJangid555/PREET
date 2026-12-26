# HJ · PREET — Documentation & Continuity Guide

> **Notice:** HJ · PREET is distributed exclusively as compiled platform installers and setup packages (`macOS`, `Windows`, `Linux`, and `Android`). This repository does **not** publish internal source code or software components.

Welcome to the official documentation hub for **HJ · PREET** — a personal, offline-first, privacy-focused AI desktop companion and multi-device voice assistant.

This guide is designed for two purposes:
1. **For Users & Testers:** Understand everything HJ · PREET does, how it runs on each operating system, how voice commands work, and how to resolve setup permissions cleanly.
2. **For Future Continuity:** Provide a complete, self-contained product and behavioral reference so anyone — or any future AI assistant starting from zero history — can immediately understand what HJ · PREET is, how its user experience works, and what rules govern future updates without exposing personal data or proprietary source architecture.

---

## Guide Index

| Document | Purpose |
| :--- | :--- |
| [**01 · What Is PREET**](WHAT_IS_PREET.md) | Product definition, core design principles, visual identity, platform scope, and privacy guarantees. |
| [**02 · How It Works**](HOW_IT_WORKS.md) | End-to-end conceptual lifecycle: first-launch setup, wake-word & voice pipeline, cross-app result numbering, desktop toggle mode, memory, and device adaptation. |
| [**03 · Commands & Troubleshooting**](COMMANDS_AND_TROUBLESHOOTING.md) | Complete natural-language English voice command reference and step-by-step fixes for launch, mic, audio, or permission issues across macOS, Windows, Linux, and Android. |

---

## Quick Orientation Summary

- **Brand & Identity:** Software monogram is **HJ**; assistant name, voice persona, and animated avatar identity is **PREET**.
- **Core Rule — 100% Offline-First Core:** Everyday voice commands, app launching, media playback, web search, numbered result selection, timers/alarms/reminders, screen/PDF reading, calculations, and device status must work without internet, cloud accounts, subscriptions, or external API keys.
- **Privacy Guarantee:** Localhost-only operation by default, masked network identifiers in the UI, lock-screen pause behavior, zero unsolicited shell execution, and zero personal user telemetry.
- **Adaptive Performance:** Automatically scales visuals and background workload for low-RAM devices (`<= 4.5 GB`) as well as high-performance desktops.
