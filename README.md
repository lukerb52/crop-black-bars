# crop-black-bars

Detects the black bars (letterboxing or pillarboxing) that are sometimes
encoded into a video and removes them, restoring the content's original aspect
ratio. Only the video stream is re-encoded; audio, subtitles, attachments,
chapters and metadata are copied unchanged.

## How it works

1. `ffprobe` finds the main video stream and the duration.
2. ffmpeg's `cropdetect` filter scans several evenly spaced parts of the video
   (5 by default, 5 seconds each). The final crop is the smallest area that
   contains everything detected in every sample, so a dark scene can't make it
   crop away picture.
3. If bars were found, the video is re-encoded with a `crop` filter. Files
   without bars are skipped.

## Requirements

- bash 4.4 or newer
- ffmpeg (with `ffprobe`)

## Installation

### Arch Linux (AUR)

```sh
yay -S crop-black-bars
```

### Manual

```sh
sudo make install                # installs to /usr/local
make PREFIX=~/.local install     # or for your user only
```

## Usage

```
crop-black-bars [OPTIONS] FILE... [-- FFMPEG_OUTPUT_OPTIONS...]
```

The output is written next to each input as `NAME.crop.EXT`.

```sh
crop-black-bars movie.mkv                 # writes movie.crop.mkv
crop-black-bars *.mp4                     # several files
crop-black-bars -n movie.mkv              # only show the detected crop and the ffmpeg command
crop-black-bars -q 20 -p slow movie.mkv   # change quality and preset
crop-black-bars -o out.mkv movie.mp4      # choose the output file
crop-black-bars movie.mkv -- -tune film   # pass extra options to ffmpeg
```

| Option | Description | Default |
| --- | --- | --- |
| `-o, --output FILE` | output file (only with a single input) | `NAME.crop.EXT` |
| `-e, --encoder NAME` | ffmpeg video encoder | auto |
| `-q, --crf N` | quality, lower is better | per encoder |
| `-p, --preset NAME` | encoder preset | encoder's default |
| `-s, --samples N` | number of points in the video to scan | 5 |
| `-t, --sample-length SEC` | seconds to scan at each point | 5 |
| `-l, --limit N` | black threshold; 0–1 is relative to the bit depth, larger values are absolute | 0.094 |
| `-r, --round N` | make the cropped width/height divisible by N | 2 |
| `-n, --dry-run` | detect and print the ffmpeg command without encoding | |
| `-f, --force` | overwrite existing output files | |
| `-h, --help` | show help | |
| `-V, --version` | show the version | |

### Encoder selection

Unless `--encoder` is given, the encoder is picked from the source codec:

| Source codec | Encoder | Default CRF |
| --- | --- | --- |
| hevc | libx265 | 20 |
| vp9 | libvpx-vp9 | 24 |
| av1 | libsvtav1 | 25 |
| anything else | libx264 | 17 |

If the chosen encoder isn't available in your ffmpeg build, libx264 is used.

## License

[GPL-3.0-or-later](LICENSE)
