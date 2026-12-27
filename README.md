# Homebrew tap for Bindy

[Bindy](https://github.com/watsonryan/Bindy) keeps track of your AI coding sessions, tells you when you’re needed, and takes you straight back to the right terminal. This beta targets Apple silicon on macOS 13 or later. It has an ad-hoc signature and lacks Apple notarization. If macOS blocks it, keep protections enabled and use the [source installation](https://github.com/watsonryan/Bindy/blob/main/docs/guide.md#from-source).

Review the [cask](https://github.com/watsonryan/homebrew-bindy/blob/main/Casks/bindy.rb) first. If you trust it, use the following commands. On older Homebrew versions without `brew trust`, omit the middle line.

```sh
brew tap watsonryan/bindy
brew trust --cask watsonryan/bindy/bindy
brew install --cask watsonryan/bindy/bindy
```

For updates, quit Bindy and run `brew upgrade --cask watsonryan/bindy/bindy`.

On first launch, choose Codex or Claude Code in the setup guide. To connect Codex from the shell, sign in to the CLI and run the following commands.

```sh
bindyctl setup install codex
bindyctl start
```

Open **Setup → Reload open chats** in Bindy or restart Codex. Review the four Bindy commands in `/hooks`, then run `bindyctl doctor`. Start with **Stop** for completion alerts. See the [setup guide](https://github.com/watsonryan/Bindy/blob/main/docs/guide.md#check-codex) for details. Claude Code is opt-in.

Press **⌘⇧B** to see your Sessions, **⌘⇧Enter** to jump to the latest request or **⌘⇧Space** to start a separate Quick ask. Use **Review** to answer supported prompts in the popup. [Learn how replies work](https://github.com/watsonryan/Bindy/blob/main/docs/guide.md#replying-to-a-question) and check [terminal support](https://github.com/watsonryan/Bindy/blob/main/docs/terminals.md).

With all four Codex hooks trusted, Bindy can reconnect to active chats on the shared local server after restarting. Choose **Send to session** to share a screenshot or follow up in a working or idle Codex chat. Use **Quick ask → History → Keep chats after restart** to save encrypted transcripts and text drafts. History is off by default.

Turn on **Hide when idle** from the glasses menu to reduce memory between alerts. In **Settings → Notifications**, choose **Ask test question** to check local replies or **Silence alerts for the focused pane** to skip pop-ups while you’re working in that pane. Review the last 50 alerts to find out why each appeared or stayed quiet. You can also mute a project, snooze pop-ups or turn on Do Not Disturb.

To uninstall, turn off **Open at login**, remove the hooks you enabled from Settings, quit Bindy and restart affected CLIs. Then run `brew uninstall --cask bindy`. Your preferences in `~/.bindy` are preserved.

This tap is distributed under the [MIT license](LICENSE).
