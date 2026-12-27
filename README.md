# Homebrew tap for Bindy

[Bindy](https://github.com/watsonryan/Bindy) brings Codex and Claude Code questions, approvals and completion alerts to the desktop. This beta targets Apple silicon on macOS 13 or later. It has an ad-hoc signature and lacks Apple notarization. If macOS blocks it, keep protections enabled and use the [source installation](https://github.com/watsonryan/Bindy/blob/main/docs/guide.md#from-source).

Review the [cask](https://github.com/watsonryan/homebrew-bindy/blob/main/Casks/bindy.rb) first. If you trust it, use the following commands. On older Homebrew versions without `brew trust`, omit the middle line.

```sh
brew tap watsonryan/bindy
brew trust --cask watsonryan/bindy/bindy
brew install --cask watsonryan/bindy/bindy
```

For Codex, sign in to the CLI and connect Bindy.

```sh
bindyctl setup install codex
bindyctl start
```

Restart Codex, review the four Bindy commands in `/hooks`, then run `bindyctl doctor`. Turn on **Hide when idle** from the glasses menu to reduce memory between alerts. Choose **Notification history** to review the last 50 alerts and mute a project. **Do Not Disturb** pauses pop-ups indefinitely. **Snooze** pauses them for 15 minutes to 4 hours. Claude Code is opt-in.

To uninstall, turn off **Open at login**, remove the hooks you enabled from Settings, quit Bindy and restart affected CLIs. Then run `brew uninstall --cask bindy`. Your preferences in `~/.bindy` are preserved.

This tap is distributed under the [MIT license](LICENSE).
