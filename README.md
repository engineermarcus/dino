# dino 🦕

A tiny Termux CLI that watches your clipboard, grabs any video links you copy
(TikTok, Instagram, Facebook, Twitter/X, YouTube, and anything else
[yt-dlp](https://github.com/yt-dlp/yt-dlp) supports), and downloads them at
the best available quality — one by one, no fuss.

## Install (Termux)

```
curl -fsSL https://raw.githubusercontent.com/engineermarcus/dino/main/install.sh | bash
```

This installs `termux-api`, `ffmpeg`, `python`, `yt-dlp`, and drops the `dino`
script into `$PREFIX/bin` so you can just run `dino` from anywhere.

You'll also need the **Termux:API** companion app installed from
[F-Droid](https://f-droid.org/packages/com.termux.api/) or Google Play —
that's what lets Termux read your clipboard.

## Usage

```
dino                       # read clipboard once, download any link(s) found
dino --watch               # keep polling clipboard, auto-download new links (Ctrl+C to stop)
dino --dir ~/Downloads     # set a custom output folder
dino --interval 5          # change polling interval for --watch (seconds)
dino <url> [<url> ...]     # skip the clipboard, download specific URL(s) directly
```

Copy multiple links before running `dino` and it'll queue them all up and
download one after another.

By default, downloads are saved to `~/storage/downloads/dino` (i.e. your
phone's shared `Downloads/dino` folder), so files show up in your normal
Android file manager and gallery apps. Make sure you've run
`termux-setup-storage` once so `~/storage` is linked. Use `--dir` to override.

## How it works

1. Reads clipboard text via `termux-clipboard-get`.
2. Extracts every URL found (handles multiple links pasted at once).
3. Dedupes them and downloads each with `yt-dlp`, using format selection
   tuned per platform (TikTok, Instagram, Facebook, Twitter/X) so you get the
   best available resolution rather than whatever progressive stream happens
   to load first.
4. Merges video+audio to `.mp4` via `ffmpeg` when the source provides
   separate streams.

## Manual install (non-Termux or manual setup)

```
pip install yt-dlp
git clone https://github.com/<you>/dino
cd dino
chmod +x dino
./dino <url>
```

(Clipboard mode requires Termux + Termux:API; on desktop just pass URLs
directly as arguments.)

## License

MIT — see [LICENSE](LICENSE).

## Disclaimer

Only download content you have rights to use, or that's covered by fair
use / personal use in your jurisdiction. This tool doesn't bypass any
paywalls or private-content restrictions — it just automates what yt-dlp
already does for publicly accessible media.

