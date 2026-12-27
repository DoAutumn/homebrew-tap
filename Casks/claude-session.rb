cask "claude-session" do
  version "26.12.1"
  sha256 "4e36aa2d92f07f748d5cbd597768d53785557714b70b6b520bdbd6ecc40d0592"

  url "https://github.com/DoAutumn/session/releases/download/v#{version}/Session.app.zip"
  name "Session"
  desc "Native macOS companion for Claude Code and Cursor sessions"
  homepage "https://github.com/DoAutumn/session"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Session.app"

  # The app is not Apple-notarized, so Homebrew's quarantine flag would make
  # Gatekeeper refuse the first launch ("damaged, move to Trash"). Strip it here
  # rather than making every user remember `--no-quarantine` on install *and*
  # upgrade. Only possible in a third-party tap; homebrew-cask forbids this.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Session.app"]
  end

  uninstall quit: "fyi.session"

  zap trash: [
    "~/Library/Preferences/fyi.session.plist",
    "~/Library/Caches/fyi.session",
    "~/Library/Saved Application State/fyi.session.savedState",
  ]
end
