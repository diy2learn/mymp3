from pathlib import Path
import sys

import yt_dlp


def main():
    if len(sys.argv) > 1:
        url = sys.argv[1].strip()
    else:
        url = input("YouTube URL: ").strip()
    if not url:
        sys.exit("No URL provided.")

    out_dir = Path("downloads")
    out_dir.mkdir(exist_ok=True)

    opts = {
        "format": "bestaudio/best",
        "outtmpl": str(out_dir / "%(title)s.%(ext)s"),
        "noplaylist": True,
        "postprocessors": [
            {
                "key": "FFmpegExtractAudio",
                "preferredcodec": "mp3",
                "preferredquality": "192",
            }
        ],
    }

    try:
        with yt_dlp.YoutubeDL(opts) as ydl:
            ydl.download([url])
    except yt_dlp.utils.DownloadError as e:
        sys.exit(f"Download failed: {e}")

    print(f"Done. Files saved in: {out_dir.resolve()}")


if __name__ == "__main__":
    main()
