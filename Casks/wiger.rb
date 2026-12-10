cask "wiger" do
  version "1.6.0"
  sha256 "cb7892e7b7077c7947d30b5c6708096835c22cd8a5f31c1697ad541b82803f5f"

  url "https://github.com/geezowl/wiger/releases/download/v#{version}/Wiger-#{version}.dmg"
  name "Wiger"
  desc "Window switcher (Cmd-Tab) with live previews, Dock previews and window focus"
  homepage "https://github.com/geezowl/wiger"

  depends_on macos: :sonoma

  app "Wiger.app"

  # Wiger is not notarized; without this, macOS blocks the first launch ("Apple could not verify ...").
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Wiger.app"]
  end

  uninstall quit: "com.geezowl.wiger"

  zap trash: "~/Library/Preferences/com.geezowl.wiger.plist"
end
