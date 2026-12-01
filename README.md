# Homebrew tap for Witnyx

[Witnyx](https://witnyx.dev) is a release security check for software sold in the EU. It reads a software bill of materials (SBOM) and reports actively exploited vulnerabilities, end-of-life components, SBOM quality and vulnerability-disclosure readiness. It runs on your machine or in CI, and it needs no account.

## Install

```sh
brew install witnyx/tap/witnyx
witnyx version
```

The formula installs the native binary of the latest release for macOS on Apple silicon, Linux x64 or Linux ARM64. It needs no Java. On a Mac with an Intel processor, use the JAR or the Docker image: the [install guide](https://docs.witnyx.dev/install) shows both.

## How the formula stays current

Nobody edits `Formula/witnyx.rb` by hand. When a Witnyx release is published, the release workflow of `witnyx/witnyx` checks the release's signed `SHA256SUMS`, runs `scripts/render-formula.sh VERSION SHA256SUMS`, which writes the formula with the SHA-256 of each file, and pushes the result here. CI tests the script against a golden file, lints what it writes, and, once this repository is public, installs the formula and runs its test on Linux and macOS.

```sh
bash test/render-formula.test.sh
```

## Problems

Report a security problem as the [security policy](https://github.com/witnyx/witnyx/security/policy) of `witnyx/witnyx` says. Report anything else as an [issue in witnyx/witnyx](https://github.com/witnyx/witnyx/issues).

Licensed under the Apache License 2.0.
