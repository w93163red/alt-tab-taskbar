<div align="center">

<a href="https://alt-tab.app/"><img src="docs/readme/main.svg" alt="AltTab — Find the right window. Keep your flow. See every window, even within the same app. Pick up where you left off. Download free for Mac." width="900"/></a>

<a href="https://jb.gg/OpenSource"><img src="docs/readme/sponsor.svg" alt="Supported by JetBrains" width="900"/></a>

</div>

## alt-tab-taskbar fork

This is a personal fork of [AltTab](https://github.com/lwouis/alt-tab-macos) that adds a **persistent Windows-style taskbar** at the bottom of the screen:

[![Screenshot](screenshot.png)](screenshot.png)

- Shows all open windows with app icons and titles
- Click to focus any window instantly
- Hover to preview window thumbnails
- Per-screen taskbar for multi-monitor setups
- Filter by current Space or show all windows
- Automatically adjusts maximized windows to leave room for the taskbar
- Fully customizable: height, icon size, font size, and more

Configure in **Settings → Appearance → Taskbar**.

### Build

```bash
xcodebuild -project alt-tab-macos.xcodeproj -scheme Debug -configuration Debug -derivedDataPath DerivedData
```

See [ai/build.sh](ai/build.sh) and [ai/test.sh](ai/test.sh) for the scripts this fork is developed with.
