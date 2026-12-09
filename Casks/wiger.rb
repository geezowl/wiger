cask "wiger" do
  version "1.3.0"
  sha256 "629ac720d920abaa3a1d885ef587a1ed470a4908ed7ac512fa8d5f01ab10b6dc"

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
