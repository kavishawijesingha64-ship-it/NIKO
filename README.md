# NIKO — Niko Studio

**Desktop AI companion for Linux** · Latest packaged version: **v1.6.0**

Niko is a local-first desktop companion built around a 3D VRM avatar. It combines local speech recognition and text-to-speech with optional Groq chat and vision, screen sharing, VRM animation, and user-approved desktop controls.

> This repository is currently private. The complete runnable source package is provided in [Niko_Studio_v1.6.0.zip](./Niko_Studio_v1.6.0.zip).

## Features in v1.6.0

- **3D avatar:** VRM loading, humanoid metadata inspection, normalized-bone pose controls, procedural idle/listening/thinking/speaking states, and optional VRMA clips.
- **Voice input:** whisper.cpp local transcription.
- **Offline voice output:** Kokoro ONNX primary engine, optional Piper fallback, voice/language/mood/speed settings, and audio-driven mouth movement.
- **Voice-to-motion:** local commands for arm gestures, waving, pointing, head movement, dancing, and relaxing.
- **Camera:** local webcam preview and optional local head tracking; a still frame is sent to Groq Vision only when the user explicitly requests scene analysis.
- **Screen vision:** browser screen/window sharing with local preview; screen content is sent for remote analysis only after an explicit user request.
- **Desktop controls:** installed-app discovery and launch, window listing/focus, and reviewed text entry/normal window close with confirmation. No arbitrary shell-command endpoint is exposed.
- **VRM self-awareness:** a sanitized description of available humanoid bones, expressions, look-at, spring-bone state, and imported animation clips is included in the AI context so Niko can reason about her actual loaded rig.

## Quick start — Arch Linux

1. Download and extract `Niko_Studio_v1.6.0.zip`.
2. Open a terminal in the extracted `Niko_Studio_v1.6` folder.
3. Install system and Python dependencies:

   ```bash
   chmod +x run.sh scripts/*.sh
   ./scripts/setup_arch.sh
   ```

4. Install local speech models:

   ```bash
   ./scripts/install_kokoro.sh
   ./scripts/install_whisper_cpp.sh
   ```

5. Optional Japanese voice support:

   ```bash
   ./scripts/install_japanese_voice_support.sh
   ```

6. Optional desktop keyboard/window-control setup:

   ```bash
   ./scripts/setup_desktop_control.sh
   ```

7. Copy `.env.example` to `.env`, add your Groq API key if you want cloud chat/vision, then launch:

   ```bash
   cp .env.example .env
   nano .env
   ./run.sh
   ```

8. Open http://127.0.0.1:8765.

## Local vs online components

| Component | Runs locally? | Internet needed during use? |
|---|---:|---:|
| whisper.cpp transcription | Yes | No, after model download |
| Kokoro / Piper TTS | Yes | No, after model download |
| VRM rendering and procedural animation | Yes | CDN-loaded libraries need initial/network access unless cached |
| Camera preview and head tracking | Yes | No, after dependencies are installed |
| Screen capture preview | Yes | No |
| Groq chat | No | Yes |
| Groq Vision scene/screen analysis | No | Yes |
| Desktop app/window controls | Yes | No |

**Offline note:** Voice generation and transcription can be offline. Groq chat and Groq image analysis are cloud features and require internet. The model files are downloaded separately by the install scripts and are not stored in this repository.

## Privacy and security

- Never commit `.env`, API keys, personal recordings, screen captures, downloaded models, or private avatar files.
- The provided `.gitignore` excludes secrets, models, audio/temp files, and local VRM assets.
- Camera and screen previews are local. A still/image is sent to Groq only when you explicitly request analysis.
- Desktop typing and window closing require confirmation. Use desktop-control permissions carefully.
- Keep Niko bound to `127.0.0.1`; do not expose the local server to a public network without adding authentication and a security review.

## Project layout

The ZIP contains the runnable project: `app.py`, `voice_engine.py`, `web/`, `scripts/`, documentation, and example configuration.

## Known testing limits

The package's offline checks cover Python compilation, shell syntax, JavaScript syntax, local API routes, mocked Groq responses, voice endpoints, VRM metadata/context, desktop-control safeguards, and animation logic. Actual microphone, webcam, GPU/browser rendering, live Groq requests, Kokoro inference, whisper.cpp, and window-manager integration must be tested on the target Arch Linux desktop.

## Credits and licensing

Niko is an independent project inspired by the documented architecture of [Project Riko](https://github.com/rayenfeng/riko_project); it is not an official Riko fork or release. See [NOTICE.txt](./NOTICE.txt) and [LICENSE](./LICENSE). Runtime dependencies and models retain their own licenses.
