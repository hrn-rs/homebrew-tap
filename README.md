# hrn-rs/homebrew-tap

Homebrew formulae for [hrn](https://github.com/hrn-rs/hrn) and [hrn-desk](https://github.com/hrn-rs/hrn-desk).

```sh
brew tap hrn-rs/tap
brew install hrn
brew install hrn-desk
```

Or in one step:

```sh
brew install hrn-rs/tap/hrn
brew install hrn-rs/tap/hrn-desk
```

| Formula | Installs | Platforms |
| --- | --- | --- |
| `hrn` | `hrn`, `hrn-ast` | macOS arm64, Linux x86_64 |
| `hrn-desk` | `hrn-desk` | macOS arm64, Linux x86_64 |

The formulae install the prebuilt release archives; checksums match `SHA256SUMS.txt` on each GitHub release.

Upgrade with `brew upgrade hrn hrn-desk`.
