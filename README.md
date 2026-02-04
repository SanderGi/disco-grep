# 🕺 disco-grep

> grep, but it went to a rave

`disco-grep` runs real `grep` and turns the matches into a full-screen ANSI
light show with animations, trails, glow effects, sparkles, and optional music.

It is completely unnecessary.

It is also extremely fun.

Think:

- ✨ Matrix waterfalls
- 🌈 neon gradients
- 💫 fade trails + glow
- 🪩 bouncing DVD logos
- ⚡ chaotic text balls
- 🔢 live ticking match counter
- 🎵 optional background music with fade-out on exit

![demo gif](demo.gif)

## Install

Requires:

- Python 3.8+
- `grep`
- optional audio player:
  - macOS → `afplay`
  - Linux → `paplay`, `aplay`, `mpg123`, or `ffplay`

Make executable:

```bash
chmod +x disco-grep
```

## Usage
```bash
./disco-grep TODO -r .
./disco-grep goto linux/
./disco-grep error *.py
DISCO_GREP_TIME_S=30 ./disco-grep style test.txt
```
All arguments are passed directly to real `grep`.

## Why?

Because sometimes you want:

```
find bugs
```

but emotionally you need:

```
✨🕺 FIND BUGS BUT MAKE IT DISCO 🕺✨
```

## Disclaimer

- uses ANSI escape codes
- 100% vibe coded
- may look weird on very small terminals
- absolutely not productivity software
- may cause coworkers to ask questions

## License
Do whatever you want.
If you improve the chaos, please share it.
