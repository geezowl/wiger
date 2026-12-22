cask "wiger" do
  version "1.10.2"
  sha256 "b4da88fbdb4415cd52407811e7ff86d11eed1d3a330c5442d34c359167b8d1de"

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
