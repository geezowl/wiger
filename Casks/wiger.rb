cask "wiger" do
  version "1.5.0"
  sha256 "55e394fe8795238cd444373dd02a49ddbf1e8e292479a065c8a649f45d3d8b5a"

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
