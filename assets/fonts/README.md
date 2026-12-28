# Fonts shipped with the site

The site ships its fonts instead of downloading them from Google at run time.

| File | Font | Used for | Licence |
| --- | --- | --- | --- |
| `Poppins-Regular.ttf` | Poppins 400 | body text | SIL OFL 1.1 (`OFL.txt`) |
| `Poppins-Medium.ttf` | Poppins 500 | buttons, small titles | SIL OFL 1.1 (`OFL.txt`) |
| `Poppins-Bold.ttf` | Poppins 700 | titles | SIL OFL 1.1 (`OFL.txt`) |
| `Poppins-Italic.ttf` | Poppins 400 italic | footer | SIL OFL 1.1 (`OFL.txt`) |
| `Roboto-Regular.ttf` | Roboto 400 | nothing visible: Flutter web downloads Roboto from Google as its fallback font unless an app ships one | Apache 2.0 (`LICENSE-Roboto.txt`) |

## What was changed

These are modified versions of the original fonts: only the characters below
are kept, so each file is about 30 KB instead of 150 KB.

- U+0020–007E (Basic Latin) and U+00A0–00FF (Latin-1: every French accent, «, », ©)
- Œ œ Ÿ, – —, ‘ ’ ‚ “ ” „, •, …, ‹ ›, €, ™, −

Poppins keeps its kerning (GPOS). Its substitution table (GSUB, used for its
Devanagari letters) and the glyph names were removed; Latin text lays out
exactly as with the original font. Roboto keeps no layout table.

`test/fonts_test.dart` fails if a text of the site uses a character that
these files do not contain. To add characters, subset the original fonts
again, for example with fontTools:

```sh
pyftsubset Poppins-Regular.ttf --output-file=assets/fonts/Poppins-Regular.ttf \
  --unicodes="U+0020-007E,U+00A0-00FF,U+0152-0153,U+0178,U+2013-2014,U+2018-201A,U+201C-201E,U+2022,U+2026,U+2039-203A,U+20AC,U+2122,U+2212" \
  --layout-features='kern'
```
