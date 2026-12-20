# Yt

## Convert local media to MP3 in Termux

This script converts a video or audio file already on your device to MP3. It does not download or extract audio from YouTube. Only convert files you own or are authorized to use. For your own YouTube uploads, use YouTube Studio or Google Takeout to obtain a copy first.

Install FFmpeg in Termux:

```sh
pkg update && pkg install ffmpeg
```

If the media is in shared storage, grant Termux access once:

```sh
termux-setup-storage
```

Run the script with an input file. It saves an MP3 beside the input by default:

```sh
bash yt-to-mp3.sh "$HOME/storage/downloads/video.mp4"
```

To choose a different output path, pass it as the second argument:

```sh
bash yt-to-mp3.sh "$HOME/storage/downloads/video.mp4" "$HOME/storage/downloads/audio.mp3"
```

The script does not overwrite existing files. It requires Bash and FFmpeg.
