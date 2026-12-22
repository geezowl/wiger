## Installation

Wiger needs macOS 14 (Sonoma) or later, on Apple Silicon or Intel. It is free but not notarized by Apple, so how you install it decides whether macOS asks you to confirm it. Options 1 and 2 open Wiger right away.

### Option 1: Terminal (recommended)

```sh
curl -fsSL https://raw.githubusercontent.com/geezowl/wiger/main/install.sh | bash
```

Downloads the latest release, installs `Wiger.app` into Applications (replacing an older copy), and opens it. Run the same command again to update.

### Option 2: Homebrew

```sh
brew tap geezowl/wiger https://github.com/geezowl/wiger
brew trust geezowl/wiger
brew install --cask geezowl/wiger/wiger
```

`brew trust` is needed once on recent Homebrew versions, which only load casks from third-party taps you have trusted. Update with `brew update && brew upgrade --cask geezowl/wiger/wiger`.

### Option 3: DMG (the .app)

1. Download `Wiger-<version>.dmg` from [Releases](https://github.com/geezowl/wiger/releases/latest), open it, and drag `Wiger.app` into **Applications**.
2. Open `Wiger.app`. macOS says **"Wiger.app" Not Opened**. Click **Done** (not Move to Trash).
3. Open **System Settings → Privacy & Security** and scroll down to **Security**. Next to *"Wiger.app" was blocked to protect your Mac*, click **Open Anyway**, then enter your password.
4. Click **Open** in the dialog that follows. macOS remembers this, so you only do it once per install.

Or skip steps 2 to 4 by running this in Terminal after step 1:

```sh
xattr -dr com.apple.quarantine /Applications/Wiger.app
```

### Updating

Wiger checks for new releases. When one is out, a banner appears at the top of its menu: **Update with Homebrew** or **Download DMG**. Neither triggers the security prompt, and your permissions stay.

### First launch: sign in

Wiger asks you to sign in once with a free Geezowl account. Enter your email, then the 8-digit code we send you (check Spam if it doesn't arrive). No password. You stay signed in, also offline. See [Privacy](https://github.com/geezowl/wiger#privacy) for what is kept with your account.

### First launch: permissions

Wiger lives in the menu bar. After you sign in, its menu shows a **Permissions** card:

- **Accessibility** (required): lets Wiger take over ⌘⇥ and read, focus and close windows.
- **Screen Recording** (optional): live window previews. Without it, cards show the app icon.

Click **Grant**, then turn Wiger on in **System Settings → Privacy & Security**. ⌘⇥ starts working as soon as Accessibility is allowed. Permissions are kept when you update.

### Good to know

- While Wiger runs it turns off the macOS ⌘⇥ switcher and turns it back on when it quits. If Wiger ever crashes and ⌘⇥ does nothing, open Wiger again (or log out and back in).
- If Wiger's menu shows **Secure Input is on**, an app (often *loginwindow* after unlocking the screen, or a password field) is blocking keyboard tools. ⌘⇥ keeps working; to clear it, lock and unlock the screen or leave the password field.

### Uninstall

Quit Wiger from its menu, then delete `/Applications/Wiger.app`, or run `brew uninstall --cask --zap geezowl/wiger/wiger`.
