cask "wiger" do
  version "1.1.0"
  sha256 "b69d0b6f8c99f21f034a3e6e0122850ea90d6380992e469efd87c19d1ffa04b7"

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
