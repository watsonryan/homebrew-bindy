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

Open **Setup → Reload open chats** in Bindy or restart Codex. Review the four Bindy commands in `/hooks`, then run `bindyctl doctor`. Start with **Stop** for completion alerts. See the [setup guide](https://github.com/watsonryan/Bindy/blob/main/docs/guide.md#check-codex) for details. Claude Code is opt-in.

Turn on **Hide when idle** from the glasses menu to reduce memory between alerts. In **Settings → Notifications**, choose **Silence alerts for the focused iTerm pane** to skip pop-ups while you’re working in that pane. You can also review the last 50 alerts, mute a project, snooze pop-ups or turn on Do Not Disturb.

To uninstall, turn off **Open at login**, remove the hooks you enabled from Settings, quit Bindy and restart affected CLIs. Then run `brew uninstall --cask bindy`. Your preferences in `~/.bindy` are preserved.

This tap is distributed under the [MIT license](LICENSE).
