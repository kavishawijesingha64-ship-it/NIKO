# Publish Niko Studio

The repository is currently private. To sync the full Niko Studio source package and publish the first release:

1. Download and extract the complete Niko Studio v1.6.0 GitHub-ready ZIP from the project chat.
2. On Arch Linux install tools: `sudo pacman -S --needed git github-cli rsync`.
3. Authenticate: `gh auth login`.
4. Open a terminal in the extracted `Niko_Studio_v1.6` directory and run:
   ```bash
   chmod +x scripts/publish_github.sh
   ./scripts/publish_github.sh
   ```

The script clones this private repository, synchronizes the actual app source to `main`, commits and pushes changes, then creates and pushes tag `v1.6.0`. The tag triggers `.github/workflows/release.yml`, which builds a clean source ZIP and attaches its SHA-256 checksum to a GitHub Release.

The publisher excludes `.env`, API-key-like strings, virtual environments, caches, downloaded model weights, Whisper source/build files, audio recordings, temporary data, VRM avatars, and VRMA assets. It does not rewrite Git history or force-push.

The CI workflow runs Python compilation, shell syntax checks, JavaScript syntax checks, and offline smoke tests on pushes and pull requests.
