# NIKO — Niko Studio

**Local-first desktop AI companion project** · Current development line: **v3.0.0**

Niko is a desktop AI companion project built around a 3D VRM avatar. The current v3 work focuses on AI routing, project/file-system cleanup, avatar animation, and local voice support.

> **Repository status:** this GitHub repository currently contains project documentation, CI/release workflow scaffolding, and publishing helpers. It does **not yet contain the complete runnable Niko Studio application source**. The v3.0.0 voice-bundled ZIP was assembled from the Niko v3 working copy available in the project workspace; it has not been published as a GitHub Release here.

## Latest package: v3.0.0 Voice Bundle

The voice-bundled package includes offline runtime assets and setup scripts for Linux x86_64:

| Included item | Purpose |
|---|---|
| Whisper.cpp 1.9.6 source archive | Local speech-recognition engine source |
| `ggml-tiny.bin` | Whisper tiny model |
| Piper Linux x86_64 runtime archive | Local text-to-speech engine |
| `en_US-lessac-medium.onnx` | Piper English voice model |
| `en_US-lessac-medium.onnx.json` | Piper voice configuration |

The package also includes `setup.sh`, `run.sh`, a voice-bundle setup guide, and a manifest containing asset sizes and SHA-256 checksums.

### Voice pipeline goal

1. Microphone audio is captured by the local application.
2. Whisper.cpp transcribes speech locally.
3. Niko processes the text and prepares a response.
4. Piper generates spoken output locally.

**Important:** This describes the intended local voice flow, not a claim that every stage has passed a live end-to-end test. The packaged Whisper source was extracted successfully, but its compilation did not finish in the available test window. Physical microphone/speaker testing and full live voice-pipeline testing remain outstanding. Kokoro is not included in this voice bundle.

## Verification recorded for the v3.0.0 voice bundle

- ZIP integrity check: passed.
- Python compilation check: passed.
- Automated test suite: **38 passed**.
- Piper archive extraction and inference smoke test: passed; a valid WAV file was generated.
- Whisper source archive extraction: passed.
- Whisper compilation: **not completed**.
- Physical microphone, speaker, and full end-to-end tests: **not performed**.

These checks were run against the packaged workspace copy, not against a complete source tree currently stored in this GitHub repository.

## Installation notes

On a supported Linux x86_64 system, from the extracted voice-bundle package:

```bash
chmod +x setup.sh run.sh
./setup.sh
./run.sh
```

The setup script prepares the bundled voice assets and runtime. Initial setup may need internet access for operating-system and Python dependencies. Review the setup guide before running it.

## Privacy and asset handling

- Do not commit `.env`, API keys, recordings, screen captures, private VRM/VRMA files, or downloaded model weights.
- Keep the local web server bound to `127.0.0.1`.
- Camera and screen access should be explicit and user-controlled.
- Desktop actions should require confirmation.
- Model and voice assets retain their own licenses; check those licenses before redistribution.

## Project documentation

- [Animation and VRM notes](ANIMATIONS.md)
- [Changelog](CHANGELOG.md)
- [Publishing instructions](PUBLISHING.md)
- [Third-party notices](NOTICE.txt)

## Credits and licensing

Niko is an independent project inspired by the documented architecture of [Project Riko](https://github.com/rayenfeng/riko_project). It is not an official Riko release. See [NOTICE.txt](NOTICE.txt) and [LICENSE](LICENSE) where present. Runtime dependencies and model assets retain their own licenses.
