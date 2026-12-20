# YT MP3 Android app

The APK is a share target and URL launcher for the Termux workflow documented above.

1. Install Termux from F-Droid (the Play Store Termux package is not compatible with this app).
2. Install `YtMp3.apk`.
3. Open YT MP3 and tap **Setup Termux**.
4. Approve Termux storage access if prompted.
5. Paste a YouTube URL and tap **Download**, or share a YouTube link directly to YT MP3.

The app sends commands to Termux through `com.termux.RUN_COMMAND`. MP3 files are saved by the same `yt-dlp` script in `~/storage/downloads/YT-MP3`.

## Signing key

`build-apk.sh` creates `ytmp3-release.keystore` beside the script on its first run and reuses it for later builds. Keep this file private and back it up securely; without it, you cannot publish updates that install over an APK signed with the same key. The keystore password used by the build script is `android`. The keystore is ignored by Git and is not included in the repository.
