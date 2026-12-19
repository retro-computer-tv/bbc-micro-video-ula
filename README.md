# The BBC Micro's Video ULA: programs from the film

The programs from Retro Computer TV's film [The BBC Micro's Video ULA: How Acorn Drew Eight Screen Modes](https://www.youtube.com/watch?v=YMxpTu-2Y1w), ready to run on a BBC Micro Model B or an emulator. Each one is a short BBC BASIC program, with BASIC's own assembler for anything that has to keep time with the picture.

| Program | What it shows | In the film |
|---|---|---|
| one-byte | The byte &39 written across the screen in MODE 0, 1 and 2, with bands of single bits and other patterns under it: one byte, three different pictures. | Why does one byte make three pictures |
| modes | Our test picture (colour bars, two lines of text and a diagonal) in each of the eight modes, MODE 0 to MODE 7. | The same chapter, and the next but one |
| wrong-colour | White text in MODE 1, then each of the four palette entries that make white set to red in turn, so every letter comes out part red and part white. | How can one wrong colour split every letter in two? |
| palette | VDU 19 changing a colour in MODE 0, 1 and 2, the flashing colours at two speeds, then all sixteen palette entries written straight to the Video ULA in MODE 0. | The same chapter |
| rings | Sixteen rings drawn once in MODE 2, then recoloured every half second by palette writes alone. | The same chapter |
| fill | Screen memory written a byte at a time from its start at &3000, in MODE 0 and then MODE 2: eight lines down a character cell, then on to the next. | If the video chip can't tell MODE 3 from MODE 0, what can? |
| scroll | The picture moved by the 6845's start address, a character cell at a time and then a row at a time; the picture running past the end of memory; the four screen sizes; the operating system's scroll; a scroll that copies every byte, tearing as it goes; MODE 7. | The same chapter |
| teletext | Our MODE 7 page: double height, the seven colours, flashing, block graphics, lower case and coloured backgrounds, every one of them a control code in screen memory. | Who draws the screen a BBC Micro wakes up in |
| three-modes | One picture shown in MODE 0, MODE 1 and MODE 2 on the same screen at once, the Video ULA switched twice in every frame. | How can one screen be in three modes at once? |
| every-line | White text over a background colour written afresh on every one of the picture's 256 lines, the bands creeping up a line each frame. | Can you change the picture on every line? |
| rupture | One screen's memory shown as four slices in our own order, the middle two sliding opposite ways: four 6845 frames in every TV frame. | The same chapter |

## Run them

Nothing to build: each program has a disc image in the [run](run) folder that boots straight into it. They're written for a BBC Micro Model B (OS 1.20, BASIC 2) with a disc filing system.

| Program | Disc image |
|---|---|
| one-byte | [one-byte.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/one-byte.ssd) |
| modes | [modes.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/modes.ssd) |
| wrong-colour | [wrong-colour.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/wrong-colour.ssd) |
| palette | [palette.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/palette.ssd) |
| rings | [rings.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/rings.ssd) |
| fill | [fill.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/fill.ssd) |
| scroll | [scroll.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/scroll.ssd) |
| teletext | [teletext.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/teletext.ssd) |
| three-modes | [three-modes.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/three-modes.ssd) |
| every-line | [every-line.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/every-line.ssd) |
| rupture | [rupture.ssd](https://github.com/retro-computer-tv/bbc-micro-video-ula/raw/main/run/rupture.ssd) |

**In an emulator.** Set [b2](https://github.com/tom-seddon/b2/releases), BeebEm, MAME or any BBC Micro emulator to a Model B, load the disc image into drive 0 and press SHIFT+BREAK (or use the emulator's autoboot). The disc types the program into BASIC and runs it.

**On a real BBC Micro.** Write the disc image to a floppy, or put it on a Gotek or an SD card interface, put it in drive 0 and press SHIFT+BREAK.

**Steps.** one-byte, modes, wrong-colour, palette, fill, scroll and teletext move on to their next step when you press a key, and go back to MODE 7 after the last. rings, three-modes, every-line and rupture run until you press BREAK; three-modes, every-line and rupture turn interrupts off, so only BREAK stops them. After BREAK, type `OLD` and then `LIST` to see the program. Every program is also in the [programs](programs) folder as text, to read or type in.

**Timing.** three-modes, every-line and rupture count microseconds from the start of each frame, so they're for a 2 MHz Model B: on a Master or an Electron the switches land in the wrong places. Two things to try in three-modes:

- Line 130 holds the two timers. Make 6919 smaller or larger and both joins move up or down the picture: 64 microseconds is one line.
- Line 510 is the middle band's palette, MODE 1's. Give it line 500's numbers, MODE 0's, and the middle band comes out in black and white, read through a table meant for the band above.

## Building

Only needed after changing a program. With Python 3:

```
python build.py
```

writes a disc image for every program in `programs` into `run`.

## Licence

MIT: see [LICENSE](LICENSE). The programs are ours; no ROMs are included, and an emulator brings its own.
