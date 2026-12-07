# Homebrew Tap

## slapex

Install the [slapex](https://github.com/kiyohara/slapex) cask and check its version.

```sh
brew install --cask kiyohara/tap/slapex
slapex --version
```

## git-secure-enclave-sign

Sign Git commits with a Secure Enclave key on an Apple Silicon Mac running macOS 14 or later. See the [project README](https://github.com/kiyohara/git-secure-enclave-sign#利用の流れ) for key setup and Git configuration.

```sh
brew install kiyohara/tap/git-secure-enclave-sign
git-secure-enclave-sign --help
```

## Release Maintenance

The `slapex` cask is generated from the main `kiyohara/slapex` repository by GoReleaser.

The initial `v1.0.0` cask was bootstrapped manually because that release existed before the tap automation was added.
