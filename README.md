Yes, this is the best way. One script, then you just share any YouTube video to Termux and MP3 downloads automatically.

1. One-time setup in Termux
pkg update -y
pkg install python ffmpeg -y
pip install -U yt-dlp
termux-setup-storage
Tap Allow for storage permission.

2. Create the script
Copy-paste this whole block in Termux:
cat > ~/ytmp3.sh << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash

Colors
GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

URL="$1"

if [ -z "$URL" ]; then
  echo -e "${RED}Usage: ./ytmp3.sh \"YOUTUBE_LINK\"${NC}"
  echo "Or paste link now:"
  read URL
fi

Download folder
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
3. Use it
./ytmp3.sh "https://youtu.be/dQw4w9WgXcQ"
Or just run `./ytmp3.sh` and paste link.

MP3 will come with thumbnail + title/artist embedded, best quality (320kbps VBR).

4. Bonus: Share directly from YouTube app
This makes it like a real app. Run once:
mkdir -p ~/bin
cat > ~/bin/termux-url-opener << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
~/ytmp3.sh "$1"
EOF
chmod +x ~/bin/termux-url-opener
Now in YouTube: *Share > Termux* > MP3 auto downloads. No copy-paste.

---

Want me to add options to this script?
1. Playlist full download
2. Choose quality 128k / 320k to save data
3. Download only part of video (like 1:00 to 2:30 for ringtone)
