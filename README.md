# pgremlin Homebrew tap

The desktop app for pgremlin, the agent that turns a GitHub issue into a tested draft
pull request in your own fork, and stops for you to review it before anything ships.

```sh
brew tap pgremlin/tap
brew trust pgremlin/tap
brew install --cask pgremlin
```

Homebrew asks you to trust a tap that is not its own before it loads a cask from it.

The app drives the `pgremlin` command line tool, which the cask does not include:

```sh
curl -fsSL https://pgremlin.com/install.sh | sh
```

The app is not yet notarized by Apple, so macOS may ask you to confirm the first open
(System Settings, Privacy & Security, Open Anyway).

Apple silicon only. More at https://pgremlin.com/install
