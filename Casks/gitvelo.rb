cask "gitvelo" do
  version "0.8.0-beta.3"
  sha256 "ef41e6ea80ad1b101566fcfdb3cc2ca368456341a5f4386c5d9bf59b715d6cf4"
  # GitVelo updates itself on standalone macOS builds. Declaring this lets
  # Homebrew compare the installed app bundle instead of the Caskroom record,
  # so an in-app update is not reported as outdated.
  auto_updates true

  url "https://github.com/chdaliu/git-velo-app/releases/download/v#{version}/gitvelo-#{version}-macos-universal.dmg"
  name "GitVelo"
  desc "Cross-platform Git GUI client"
  homepage "https://github.com/chdaliu/git-velo"

  depends_on macos: :monterey

  app "gitvelo.app"
  binary "#{appdir}/gitvelo.app/Contents/MacOS/gitvelo", target: "gitvelo"

  # The community builds are ad-hoc signed. Removing the quarantine attribute
  # keeps the first launch from being blocked by Gatekeeper.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/gitvelo.app"], must_succeed: false
  end

  # macOS data lives in Application Support. The legacy path is listed too so
  # uninstalling removes files left by beta builds that used it.
  zap trash: ["~/Library/Application Support/GitVelo", "~/.config/gitvelo"]
end
