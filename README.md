# Homebrew tap for CRAPy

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
