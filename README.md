# Wiger

A **⌘⇥ window switcher** for macOS that shows *every window*, grouped by app, with live previews on Liquid Glass. Also adds **Dock hover previews** and **Window Focus**. Free.

<p>
  <img src="images/menu.png" width="300" alt="Wiger menu">
  <img src="images/about.png" width="300" alt="About Wiger">
</p>

## Download

Get the latest version from [Releases](../../releases/latest):

| File | Contents |
|---|---|
| `Wiger-<version>.dmg` | `Wiger.app`, drag it into Applications |
| `Wiger-<version>.zip` | The same `Wiger.app`, zipped |

## Requirements

macOS 14 (Sonoma) or later, Apple Silicon or Intel. Liquid Glass needs macOS 26 or later; older systems get a frosted blur.

## Installation

The quickest way, which also opens Wiger without any macOS security prompt:

```sh
curl -fsSL https://raw.githubusercontent.com/geezowl/wiger/main/install.sh | bash
```

Or with Homebrew:

```sh
brew tap geezowl/wiger https://github.com/geezowl/wiger
brew trust geezowl/wiger
brew install --cask geezowl/wiger/wiger
```

Or download the DMG and drag `Wiger.app` into Applications. Wiger is not notarized, so macOS blocks the first launch until you allow it in **System Settings → Privacy & Security → Open Anyway**. See [INSTALL.md](INSTALL.md) for every option step by step, including permissions; the same guide is attached to each release.

## Features

### ⌘⇥ Window Switcher
- Every window, not just every app, grouped by app and ordered by recent use. The first ⌘⇥ jumps to the app you used before.
- Live previews; minimized, hidden, full-screen and Split View windows are marked. Full-screen windows get their own section.
- Three styles: **Grid**, **Card Stack** (hover a stack to fan it open) and **Windows Only**.
- Sections by category (Browsers, Chat, Productivity, Development, ...): rename them, change their icon, colour and order, or create your own, and move any app into another section.
- Vertical or horizontal scrolling when windows don't fit on screen; adjustable preview size.
- Full-screen Liquid Glass backdrop with adjustable transparency and darkness.
- Multi-monitor: shows only the windows on the display you're on.
- Keys: ⌘⇥ / ⌘⇧⇥ cycle · ⌘\` next app · arrow keys move in any direction · **W** or the card's ✕ close (the app quits when it was its last window) · **M** minimize · **H** hide · **Q** quit · Esc cancel. A quick ⌘⇥ tap switches instantly.

### Dock Previews
Hover an app's Dock icon to see all its windows, minimized and full-screen ones included. Click to open, × to close.

### Window Focus
Dims everything behind the active window, with an adjustable level. Pauses while Stage Manager is on.

All settings live in the menu bar, and every slider snaps to presets.

### Updates
When a new version is out, a banner appears at the top of Wiger's menu and a small dot on its menu bar icon. Choose **Update with Homebrew** (runs in the background with a progress bar, then **Restart Now**) or **Download DMG**. Your settings and permissions stay.

## Privacy

Window previews stay in memory and are never saved or sent anywhere. Wiger never reads or sends window contents, window titles, app names or files.

Wiger needs a free Geezowl account: you sign in with your email and a one-time code, no password. With your account, Wiger keeps the following on Geezowl's server so the app can be improved:

- **Account:** your email address, and when you joined and last used Wiger.
- **Your Mac, once a day:** Wiger and macOS version, Mac model, chip, memory, number and size of displays, language, region and time zone, and whether Wiger came from Homebrew or the DMG.
- **Country:** worked out on the server from your connection. Your IP address is not stored.
- **Settings:** which Wiger features are on (switcher style, Dock Previews, Window Focus and similar).
- **Only when you send them:** your feedback, and a crash report if Wiger quits unexpectedly and you choose **Send Report**.

The update check is a plain request to this repo's Releases page with no data about you; turn it off in **General → Check for updates**.

## Support and follow

Wiger is free. If it helps you, you can [buy me a coffee on Saweria](https://saweria.co/geezowl) ☕

Follow Geezowl on [Instagram](https://www.instagram.com/geezowl), [TikTok](https://www.tiktok.com/@geezowl.tt) and [YouTube](https://www.youtube.com/@geezowl_tv).

## License

Freeware. Free to use and share unmodified; the source code is not released. See [LICENSE](LICENSE).

## Issues

Report them in [Issues](../../issues).
