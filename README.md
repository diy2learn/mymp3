# mymp3

Tiny CLI to download a YouTube video as a 192 kbps MP3 using `yt-dlp` + `ffmpeg`.

## Requirements

- Python 3.9+
- [`uv`](https://docs.astral.sh/uv/) — fast Python package manager
  ```bash
  curl -LsSf https://astral.sh/uv/install.sh | sh
  ```
- `ffmpeg` — required by `yt-dlp` to convert audio to MP3
  - macOS: `brew install ffmpeg`
  - Ubuntu/Debian: `sudo apt install ffmpeg`
  - Windows: `choco install ffmpeg` or `winget install ffmpeg`
- `make` (preinstalled on macOS/Linux; on Windows use WSL or run the commands manually)

## Quick start

```bash
git clone git@github.com:diy2learn/mymp3.git
cd mymp3
make install
make run URL="https://www.youtube.com/watch?v=dQw4w9WgXcQ"
```

The MP3 is written to `./downloads/<video-title>.mp3` (folder is gitignored).

## Makefile targets

| Target | What it does |
|---|---|
| `make install` | Create `.venv/` with `uv` and install dependencies |
| `make run URL=<youtube-url>` | Download the given URL as MP3 |
| `make freeze` | Refresh `requirements.txt` with currently installed versions |
| `make upgrade` | Upgrade `yt-dlp` to the latest version (YouTube breaks it often) |
| `make clean` | Delete `.venv/` and `downloads/` |
| `make help` | List targets |

## Without make

```bash
uv venv .venv
uv pip install -r requirements.txt
.venv/bin/python download.py "https://www.youtube.com/watch?v=dQw4w9WgXcQ"
```

If you omit the URL argument, the script prompts for one interactively.

## Troubleshooting

- **`ERROR: Postprocessing: ffmpeg not found`** — install `ffmpeg` (see Requirements).
- **`HTTP Error 403` / extractor errors** — YouTube changed something; run `make upgrade` to get a newer `yt-dlp`.
- **`uv: command not found`** — install `uv` (see Requirements), then re-open your shell.
