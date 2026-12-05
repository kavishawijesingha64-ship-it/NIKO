# Changelog

## v3.0.0 — Voice bundle packaging update

This entry records the v3.0.0 voice-bundled workspace package. The full runnable application source has not yet been synced into this GitHub repository.

- Bundled Whisper.cpp 1.9.6 source and the `ggml-tiny.bin` model for local speech recognition.
- Bundled the Piper Linux x86_64 runtime, Lessac medium ONNX voice, and its JSON configuration.
- Added/updated `setup.sh` and `run.sh` for voice asset preparation and application startup.
- Added voice-bundle setup documentation and an asset manifest with SHA-256 checksums.
- Verification recorded: ZIP integrity, Python compilation, 38 automated tests, Piper extraction/inference smoke test, and Whisper source extraction passed.
- Outstanding: Whisper compilation, physical microphone/speaker checks, and full end-to-end voice testing were not completed.
- Kokoro is not included in this voice bundle.

## v1.6.0 — Desktop control, screen vision, and VRM self-awareness

- Added installed-application discovery using visible XDG desktop entries and safe application launching.
- Added window listing/focus and targeted close support for Hyprland, Sway, i3, and X11 with wmctrl.
- Added reviewed text entry into a selected window, with target focus before typing.
- Added same-origin checks and confirmation safeguards for desktop-control write endpoints. No arbitrary shell-command endpoint is exposed.
- Added browser screen/window sharing, local preview, explicit one-frame Groq Vision analysis, and stop-sharing controls.
- Added VRM self-model metadata to Groq context: normalized humanoid bones, expressions, look-at, spring-bone state, animation solver state, and imported clips.
- Added Arch Linux desktop-control setup helper and per-user ydotoold service.

## v1.4.1 — Offline voice reliability

- Corrected Japanese Kokoro G2P processing to use phoneme-based synthesis.
- Updated voice tests and kept the speech pipeline local-only.
- Added Kokoro ONNX voice settings and offline preview support.

## v1.4.0 — Offline voice

- Added Kokoro ONNX as primary local text-to-speech using the smaller INT8 CPU model.
- Added voice pack installation, voice/language/mood/speed settings, and local preview.
- Kept Piper as an optional local fallback.
- Routed generated audio through the analyser for avatar mouth movement.

## v1.3.0 — Voice-to-motion and camera

- Added local voice/text command routing for arm, hand, head, and dance gestures.
- Added timed blending and return-to-idle behavior.
- Added camera preview and explicit still-image scene questions to Groq Vision.

## v1.2.0 — VRM pose solver

- Replaced fixed Euler arm offsets with per-avatar arm-chain calibration and quaternion aiming.
- Added normalized humanoid rest-pose reset and VRM 0.x facing handling.
- Updated Three.js and three-vrm dependencies.

## v1.1.0 — Procedural animation

- Added procedural idle/state poses and VRMA clip import.

## v1.0.0 — Initial Niko Studio package

- Added local web UI, Groq chat integration, VRM viewer, and initial speech pipeline.
