# NIKO — Niko Studio

**Private desktop AI companion project for Arch Linux** · Target source release: **v1.6.0**

Niko is a local-first desktop companion built around a 3D VRM avatar. The v1.6.0 source package includes local whisper.cpp speech recognition, offline Kokoro/Piper text-to-speech, VRM animation and voice-to-motion, optional Groq chat/vision, screen sharing, camera tracking, and confirmed desktop controls.

## Repository setup status

The repository currently contains project documentation, CI checks, a tagged-release workflow, and a safe publisher helper. The complete runnable source tree is ready in the Niko Studio v1.6.0 GitHub-ready package from the project chat; it still needs to be synced from the user's Arch Linux PC.

**To publish the full source and first release:** follow PUBLISHING.md, extract the full project package, and run scripts/publish_github.sh. That script syncs the actual source to main and pushes tag v1.6.0. The tag triggers GitHub Actions to build a clean source ZIP and SHA-256 checksum and publish them under the repository's Releases tab.

## Main capabilities in the v1.6.0 source package

- VRM avatar loading, humanoid rig inspection, procedural idle/state animation, optional VRMA skeletal clips, and VRM body self-awareness context for Groq.
- Local whisper.cpp transcription and offline Kokoro ONNX voice output with optional Piper fallback.
- Local voice-to-motion commands for arms, hands, head gestures, and dance.
- Camera preview/head tracking and explicit one-frame Groq Vision requests.
- Browser screen/window sharing with explicit one-frame visual analysis.
- Installed-application launch and confirmed selected-window typing/close actions; no arbitrary shell-command endpoint.

## Local versus online

Speech recognition and TTS run locally after model downloads. VRM rendering, camera tracking, screen preview, and desktop controls are local. Groq chat and requested image analysis require internet access. Downloaded model weights, audio, .env, private VRM/VRMA files, and Whisper build sources are excluded from Git.

## Safety and privacy

- this is an only linux project if there is ani deve ho whants to port this to windows go a head i don't care
  and shoot me an e-mail kavishawijesingha64@gmail.com
- Never commit .env, API keys, recordings, screen captures, model weights, or private avatar files.
- Camera and screen frames remain local unless the user explicitly requests remote Groq analysis.
- Desktop typing and window closing require confirmation.
- The local web server should remain bound to 127.0.0.1.

## Credits and licensing

Niko is an independent project inspired by the documented architecture of Project Riko, not an official fork or release. See NOTICE.txt and LICENSE. Runtime dependencies and models retain their own licenses.


