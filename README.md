# quyctd/tap

Homebrew casks for apps by quyctd.

```sh
brew install --cask quyctd/tap/glimpse
```

| App | What it is |
| --- | --- |
| [Glimpse](https://glimpse.quyctd.dev/) | Press Space on anything: Quick Look previews for 450+ file types |

If Homebrew answers "Refusing to load cask ... from untrusted tap", trust the tap once, then install again:

```sh
brew trust quyctd/tap
```

Glimpse updates itself (Sparkle), so `brew upgrade` skips it unless you pass `--greedy`.

## Releasing a new Glimpse version

1. Publish the DMG and appcast to glimpse.quyctd.dev.
2. `scripts/bump-glimpse.sh <version>`, then commit and push.
