# Documentation

General documentation about the requirements/knowledge for this app.

# References
- [Monkey C language reference](https://developer.garmin.com/connect-iq/reference-guides/monkey-c-reference/) 
- [Resources](https://developer.garmin.com/connect-iq/core-topics/resources/)
- [Graphics](https://developer.garmin.com/connect-iq/core-topics/graphics/) 
- [Layouts](https://developer.garmin.com/connect-iq/core-topics/layouts/)
- [Customizing Fonts](https://developer.garmin.com/connect-iq/core-topics/resources/)  part of resources
- [Settings](https://developer.garmin.com/connect-iq/core-topics/properties-and-app-settings/)
- [Beta apps](https://developer.garmin.com/connect-iq/core-topics/beta-apps/)
- [Store publishing](https://developer.garmin.com/connect-iq/core-topics/publishing-to-the-store/)

# Learning points
- After experimenting with layers (screen buffers)
    - never draw text in a layer, rather draw text directly on the screen. Reason: When you draw into a Layer / Buffer, You are drawing into a palette-limited off-screen bitmap with:     
        - Reduced color depth
        - No sub-pixel text rendering
        - Glyphs are quantized to the buffer palette
        - Fonts look jagged or partially filled
        - This is by design in Connect IQ.

# Fonts

## Garmin smartwatches and limitations
- Scherm & rendering
- Lage resolutie (vaak 176×176 tot 454×454)
- Geen subpixel rendering
- Meestal 1-bit of 4-bit kleur
- Geen antialiasing voor fonts
- Fonts worden pixel-perfect gerenderd

## Font criteria
- Opensource foutn
- Scalable to bitmap font
- Grote x-hoogte
- Open vormen (a, e, s)
- Weinig contrast
- Rechtlijnige vormen
- Geen dunne serifs

## Font advice
- Inter
- Source Sans 3
- IBM Plex Sans
- Roboto Mono (voor cijfers)
- Atkinson Hyperlegible (zeer goed leesbaar)

## Pixel size
- 10–12 px → kleine labels
- 14–16 px → body text
- 18–22 px → cijfers / tijd


## Workflow IBM Plex Sans

### Prepare the font

Download IBM Plex Sans (TTF)
Use Regular first (Bold is usually too heavy at 10–12px).

Open FontForge → File → Open → IBMPlexSans-Regular.ttf

### Set correct font metrics (important at small sizes)

Before creating bitmap strikes, fix metrics so the bitmap aligns well.

#### Check EM size

Element → Font Info → General

- Units per EM: 1000 (IBM Plex default – OK)

#### Vertical metrics (critical)

Element → Font Info → OS/2 → Metrics

Recommended starting point for 10–12px:

| Metric    | Value |
|-----------|------:|
| Ascender  | 800   |
| Descender	| -200  |
| Line Gap	| 0     |

This keeps descenders short and improves readability.

### Create bitmap strikes (10px & 12px)
#### Add bitmap sizes

Element → Bitmap Strikes Available

Add:
- 10 px
- 12 px

✔ Depth: 1 bit

✔ Horizontal & Vertical DPI: 72

Click OK

### Generate the bitmap glyphs

Element → Regenerate Bitmap Glyphs

Use these settings:

| Setting             | Value  |
|---------------------|-------:|
| From outline	      | ✔      |  
| Anti-alias	      | ❌ OFF |
| Use FreeType	      | ✔      |
| Prefer native hints |	✔      |
| Grid fit	          | ✔      |

Click OK

FontForge now has two bitmap fonts embedded.

### Switch to bitmap editing mode

This is where quality is won or lost.

#### Select bitmap size

Top toolbar → choose 10 px (repeat later for 12 px)

#### Open a glyph

Double-click a, e, s, 1, 0, n

You are now editing pixel glyphs.

### Manual pixel optimization (VERY IMPORTANT)

IBM Plex is well designed, but at 10–12px it needs fixes.

#### Stroke thickness

- Ensure minimum 1 px
- Vertical stems ideally 2 px at 12px

Fix letters:
- l
- i
- t
- f

#### Counters (inside spaces)

Ensure counters are at least 2×2 px:
- e
- a
- o
- s

If not → remove pixels manually to open them.

#### Descenders

For small sizes:

- Shorten or remove descenders for:
    - g
    - p
    - q
    - y

Garmin screens benefit from visual stability more than typographic purity.

#### Numbers (critical for watches)

Fix:
- 1 → add foot or hook
- 0 → make more oval than O
- 5 vs S
- 6 vs 8

You may want to duplicate the font later and create a numeral-optimized version.

### Spacing & bearings
#### Side bearings

In bitmap view:
- Leave 1 px minimum left/right
- Avoid touching bounding box

Check:
- i
- l
- punctuation (. :)

#### Space width

Select space glyph:
- 10px → width ≈ 3 px
- 12px → width ≈ 4 px

### Repeat for 12px

Switch bitmap size selector → 12 px

Repeat steps 4–6
You’ll often want:
- Slightly thicker strokes
- More open counters than 10px

### Test bitmap preview

View → New Metrics Window

Type:
```css
0123456789
Time 12:45
WALK RUN HR
```

Look for:
- Even rhythm
- No collisions
- Clear numerals

### Export bitmap font
#### Generate BDF

File → Generate Fonts

Choose:
- Format: BDF
- Bitmap fonts only ✔
- Selected size (export one size at a time)

Example filenames:
- IBMPlexSans-10px.bdf
- IBMPlexSans-12px.bdf

### Next step: Garmin conversion

Garmin does not use BDF directly.
You’ll convert this to a .fnt resource using the Connect IQ toolchain.

(If you want, I can walk you through BDF → Garmin .fnt next.)

Recommended tweaks specifically for IBM Plex Sans @ 10–12px
| Glyph	| Change                     |
|:-----:|----------------------------|
| a     | Use single-storey          |
| e	    | Open aperture aggressively |
| s	    | Flatten curves             |
| r	    | Shorten arm                |
| t	    | Raise crossbar             |
| g	    | Consider single-storey     |

Pro tip (real-world Garmin dev trick)

Many watchfaces use:
- ALL CAPS bitmap font at 10px
- Separate numeric font at 18–22px

This dramatically improves clarity.