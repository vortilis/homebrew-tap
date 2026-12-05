# Homebrew tap for VorPilot

[VorPilot](https://github.com/vortilis/vorpilot) is a desktop client for Kubernetes. This tap installs it on macOS:

```bash
brew install --cask vortilis/tap/vorpilot
```

The app updates itself from its [releases](https://github.com/vortilis/vorpilot/releases), so `brew upgrade` leaves it alone (`brew upgrade --greedy` updates it through Homebrew as well).

If you installed the app from the DMG before, Homebrew refuses to overwrite it. Let Homebrew take it over:

```bash
brew install --cask --adopt vortilis/tap/vorpilot
```

If this fails with `Operation not permitted`, macOS is keeping your terminal away from other apps: allow it in System Settings → Privacy & Security → App Management and run the command again, or move VorPilot to the Trash and install without `--adopt`. Your settings stay either way.

To remove the app together with its settings, logs and caches:

```bash
brew uninstall --cask --zap vorpilot
```

The cask is updated by each VorPilot release. Problems and questions go to the [VorPilot issues](https://github.com/vortilis/vorpilot/issues).
