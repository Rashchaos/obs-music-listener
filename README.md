🎵 Music Listener — Automatic "Now Playing" Widget for OBS

A lightweight, fully autonomous background utility for Windows that detects currently playing media in real time and outputs the track title straight to your stream via an OBS Studio text source.

✨ Key Features

• Universal Audio Source Support: Captures track metadata directly from the Windows Global System Media Transport Controls (GSMTC) — works seamlessly with Telegram, Spotify, YouTube, SoundCloud, VLC, AIMP, and any web browser.
• Smart OBS Studio Sync: Runs only when you need it — a lightweight background watcher automatically starts the script when OBS launches and cleanly terminates it once OBS is closed.
• 100% Silent Operation: Runs completely invisibly in the background with zero terminal pop-ups or cluttered system tray icons.
• Auto-Clear on Pause: Instantly clears now_playing.txt whenever playback is paused, cleanly hiding the track title from your stream overlay.
• Portable & One-Click Setup: Uses relative paths with no hardcoded directories — runs from any folder and sets itself up via a single click on install_autostart.bat.

🚀 Quick Start

1. Extract the Music-listener folder anywhere on your drive.
2. Double-click install_autostart.bat to register the background watcher in Windows Startup and launch it immediately.
3. Open OBS Studio, add a Text (GDI+) source, and check Read from file. (better use Segoe UI Symbol Regular font)
4. Browse and select now_playing.txt inside your Music-listener folder.

📂 Project Structure

• music_watcher.ps1 — core PowerShell module that reads active system media sessions.
• music_watcher.vbs — silent background trigger monitoring obs64.exe.
• install_autostart.bat — one-click Windows Startup installer.
• now_playing.txt — live-updating text file read by OBS.

---

### 👤 Author & Links
* **X (Twitter):** [@RASHCHA0S](https://x.com)
* **Patreon:** [https://patreon.com](https://patreon.com)
* **Boosty:** [boosty.to/rashcha0s](https://boosty.to)
* **Discord:** `rash4811` [Discord DM's](https://discord.com/users/356419164317024256)
