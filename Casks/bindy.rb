cask "bindy" do
  version "0.4.0-beta.1"
  sha256 "23a23082281de2cc69c9509183b30b4044c584f06ac398ed76ec57849d7b0caf"

  url "https://github.com/watsonryan/Bindy/releases/download/v#{version}/Bindy-#{version}-mac-arm64.zip"
  name "Bindy"
  desc "Desktop paperclip for Codex and Claude Code"
  homepage "https://github.com/watsonryan/Bindy"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Bindy.app"
  binary "#{appdir}/Bindy.app/Contents/Resources/app/bin/bindyctl"

  caveats <<~EOS
    This beta is ad-hoc signed and has no Apple notarization.
    If macOS blocks it, keep system protections enabled and use the source build.
    Use Bindy Settings to install hooks, then review them in /hooks in your CLI.
    Disable Open at login and remove your hooks in Settings before uninstalling.
  EOS
end
