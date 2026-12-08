#!/bin/bash
# Point the Glimpse cask at a new release. Run after the new DMG is live on the website.
#   scripts/bump-glimpse.sh 1.0.1
set -euo pipefail
version="${1:?usage: $0 <version>}"
cd "$(dirname "$0")/.."
url="https://glimpse.quyctd.dev/download/Glimpse-${version}.dmg"
sha=$(curl -fsSL "$url" | shasum -a 256 | cut -d' ' -f1)
sed -i '' -E "s/^  version \".*\"/  version \"${version}\"/; s/^  sha256 \".*\"/  sha256 \"${sha}\"/" Casks/glimpse.rb
echo "glimpse ${version}  ${sha}"
echo "Next: git commit -am \"glimpse ${version}\" && git push"
