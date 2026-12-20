# Termux YouTube to MP3 Downloader

This is the easiest way to download YouTube videos as MP3 files from Termux. Run one setup script, then share any YouTube video to Termux to download it automatically.

## 1. One-time setup in Termux

```sh
pkg update -y
pkg install python ffmpeg -y
pip install -U yt-dlp
termux-setup-storage
```

Tap **Allow** when Termux requests storage permission.

## 2. Create the script

Copy and paste this entire block into Termux:

```sh
cat > ~/ytmp3.sh << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash

# Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

URL="$1"

if [ -z "$URL" ]; then
  echo -e "${RED}Usage: ./ytmp3.sh \"YOUTUBE_LINK\"${NC}"
  echo "Or paste link now:"
  read URL
fi

# Download folder
OUT_DIR="$HOME/storage/downloads/YT-MP3"
mkdir -p "$OUT_DIR"

echo -e "${GREEN}Downloading MP3...${NC}"
echo "Link: $URL"
echo "Saving to: Download/YT-MP3"
echo ""

yt-dlp \
  -x \
  --audio-format mp3 \
  --audio-quality 0 \
  --embed-thumbnail \
  --embed-metadata \
  --no-playlist \
  --restrict-filenames \
  -o "$OUT_DIR/%(title)s.%(ext)s" \
  "$URL"

if [ $? -eq 0 ]; then
  echo ""
  echo -e "${GREEN}Done! Saved in Download/YT-MP3${NC}"
  termux-toast "MP3 Downloaded"
else
  echo -e "${RED}Failed. Updating yt-dlp and retrying...${NC}"
  pip install -U yt-dlp
  yt-dlp -x --audio-format mp3 --audio-quality 0 --no-playlist -o "$OUT_DIR/%(title)s.%(ext)s" "$URL"
fi
EOF

chmod +x ~/ytmp3.sh
```

## 3. Use it

Pass a YouTube link directly:

```sh
./ytmp3.sh "https://youtu.be/dQw4w9WgXcQ"
```

Or run the script without a link and paste it when prompted:

```sh
./ytmp3.sh
```

The MP3 includes an embedded thumbnail and title/artist metadata, and uses the best available quality (320 kbps VBR).

## 4. Bonus: share directly from the YouTube app

Create the Termux share target:

```sh
mkdir -p ~/bin

cat > ~/bin/termux-url-opener << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
~/ytmp3.sh "$1"
EOF

chmod +x ~/bin/termux-url-opener
```

In the YouTube app:

1. Tap **Share**.
2. Choose **Termux**.
3. The MP3 will download automatically to `Download/YT-MP3`. No copy-paste required.

---

## Android APK

This repository also includes an Android share-target app that sends YouTube links to Termux.
Build it on Debian/Ubuntu with `./build-apk.sh`; the output is `YtMp3.apk`.



