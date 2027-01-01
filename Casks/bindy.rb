cask "bindy" do
  version "0.9.0-beta.3"
  sha256 "43be66a8e099a0752d5868c406b691d41ba50a7105dc1ec71c142be1ef34499d"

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
