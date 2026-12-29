# Homebrew tap

## Blood Status Line

[Blood Status Line](https://github.com/danibram/blood-status-line) shows context usage, Git changes and rate limits in Claude Code and Codex CLI.
The prebuilt binary runs on Apple Silicon with macOS 15 or later and on Linux ARM64 or x86-64 with glibc 2.36 or later.

```sh
brew install danibram/tap/blood-status-line
blood-status-line --help
```

Follow the [Claude Code](https://github.com/danibram/blood-status-line#claude-code) or [Codex CLI](https://github.com/danibram/blood-status-line#codex-cli) setup instructions.
Use the path from `brew --prefix` followed by `/bin/blood-status-line` in place of `$HOME/.local/bin/blood-status-line`.

## CRAPy

[CRAPy](https://github.com/danibram/CRAPy) checks function complexity, structure and test coverage.
Install the prebuilt CLI on macOS or Linux with glibc.

```sh
brew install danibram/tap/crapy
crapy --version
crapy src
```

To update the formula, copy [crapy.rb](https://github.com/danibram/CRAPy/blob/main/packaging/homebrew/crapy.rb)
into `Formula/` and check its four SHA-256 digests against the [release](https://github.com/danibram/CRAPy/releases/latest).
Run `brew test danibram/tap/crapy` after installing the new version.
