cask "bindy" do
  version "0.7.0-beta.1"
  sha256 "09b0c6f9581a6773fc8b3384b863e70a972e0cc5e0fd2d18916ac6bca17ff41c"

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
