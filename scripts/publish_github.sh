#!/usr/bin/env bash
set -Eeuo pipefail

REPOSITORY="kavishawijesingha64-ship-it/NIKO"
VERSION="1.6.0"
BRANCH="main"
SOURCE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if [[ ! -f "$SOURCE_DIR/app.py" || ! -f "$SOURCE_DIR/web/app.js" ]]; then
  echo "Run this from the complete Niko Studio source package, not a docs-only clone." >&2
  exit 1
fi

for command in git gh rsync; do
  if ! command -v "$command" >/dev/null 2>&1; then
    echo "Missing $command. Arch: sudo pacman -S --needed git github-cli rsync" >&2
    exit 1
  fi
done

gh auth status >/dev/null 2>&1 || { echo "Run gh auth login first." >&2; exit 1; }
gh auth setup-git >/dev/null
GH_LOGIN="$(gh api user --jq .login)"
[[ -n "$GH_LOGIN" ]] || { echo "Could not identify authenticated GitHub user." >&2; exit 1; }

WORK_DIR="$(mktemp -d -t niko-publish-XXXXXX)"
trap 'rm -rf "$WORK_DIR"' EXIT
CLONE_DIR="$WORK_DIR/NIKO"

echo "Cloning $REPOSITORY..."
git clone --branch "$BRANCH" --single-branch "https://github.com/$REPOSITORY.git" "$CLONE_DIR"

# Sync the app while preserving Git metadata and excluding private/local artifacts.
rsync -a --delete \
  --exclude='/.git/' --exclude='/.env' --exclude='/.venv/' \
  --exclude='__pycache__/' --exclude='*.pyc' --exclude='/third_party/' \
  --include='/models/' --include='/models/.gitkeep' \
  --include='/models/tts/' --include='/models/tts/.gitkeep' --exclude='/models/***' \
  --include='/data/' --include='/data/audio/' --include='/data/audio/.gitkeep' \
  --include='/data/tmp/' --include='/data/tmp/.gitkeep' --exclude='/data/***' \
  --exclude='*.wav' --exclude='*.mp3' --exclude='*.ogg' --exclude='*.flac' \
  --exclude='*.vrm' --exclude='*.vrma' \
  "$SOURCE_DIR/" "$CLONE_DIR/"

cd "$CLONE_DIR"
# Remove any previously tracked local-only artifacts from the destination.
rm -f .env data/avatar.vrm
rm -rf .venv third_party
for directory in models data/audio data/tmp; do
  [[ ! -d "$directory" ]] || find "$directory" -type f ! -name '.gitkeep' -delete
done
find . -type d -name '__pycache__' -prune -exec rm -rf {} +
find . -type f \( -name '*.pyc' -o -name '*.wav' -o -name '*.mp3' -o -name '*.ogg' -o -name '*.flac' -o -name '*.vrm' -o -name '*.vrma' \) -delete

if grep -RIlE 'gsk_[A-Za-z0-9]{20,}|sk-[A-Za-z0-9]{20,}' --exclude-dir=.git --exclude='*.md' --exclude='.env.example' . >/dev/null 2>&1; then
  echo "Possible API key detected. Remove it before publishing." >&2
  exit 1
fi

git config user.name "$GH_LOGIN"
git config user.email "279257099+${GH_LOGIN}@users.noreply.github.com"
git add -A
if ! git diff --cached --quiet; then
  git commit -m "Publish Niko Studio v$VERSION source"
  git push origin "$BRANCH"
else
  echo "Repository already matches this source package."
fi

TAG="v$VERSION"
if git ls-remote --exit-code --tags origin "refs/tags/$TAG" >/dev/null 2>&1; then
  echo "Tag $TAG already exists; it was not changed."
else
  git tag -a "$TAG" -m "Niko Studio $TAG"
  git push origin "$TAG"
  echo "Pushed $TAG. GitHub Actions will build the release ZIP and SHA-256 file."
fi

echo "Repository: https://github.com/$REPOSITORY"
echo "Releases:   https://github.com/$REPOSITORY/releases"
