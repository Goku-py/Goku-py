# Design direction — Goku-py profile

## 1. The idea

The profile reads like a thin printed monograph from a working engineering practice: warm paper,
graphite rules, one verdigris band, and drawings that measure something instead of advertising it.
Nothing here pulses, counts itself, or asks for attention, because the claim being made is that the
tools are real and the person is calm about them.

## 2. Color system

Two inks and a band. No other color enters the artwork.

| Token | Light | Dark | Role |
|---|---|---|---|
| `paper` | `#F1ECE2` | `#171512` | ground of the hero and project plates |
| `surface` | `#E6DED0` | `#201D18` | quiet panel behind a screenshot, when one is needed |
| `ink` | `#1B1917` | `#E9E2D4` | the drawing's primary stroke |
| `ink-muted` | `#4C473F` | `#A8A196` | secondary strokes, fine hatching |
| `rule` | `#C9C0AF` | `#38342C` | hairlines inside the artwork only |
| `accent` | `#3C6357` | `#8FB3A6` | the single registration band |

**How these survive both GitHub themes.** GitHub gives a README no CSS: it strips `style`
attributes and rewrites text, links, rules and code blocks in its own palette. Our tokens therefore
govern the PNGs and any future export (CV PDF, slide deck, LinkedIn banner) — not the README body.
The README gets theme-aware images through one mechanism only, and it must be used for every
artwork file:

```html
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/hero/hero-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="assets/hero/hero-light.png">
  <img src="assets/hero/hero-light.png" alt="Section drawing of stacked strata" width="800">
</picture>
```

Consequence for art direction: **geometry carries the image, hue only reinforces it.** A single
unthemed PNG cannot survive the switch — light `ink` on dark `paper` measures 1.04:1, which is
invisible. So each asset ships twice, with identical composition and inverted values, and the
accent is re-inked rather than reused (light accent on dark accent is 2.94:1, too close to read as
a separate band).

Contrast, measured, on each token's intended ground:

- Light: `ink`/`paper` 14.9:1 · `ink-muted`/`paper` 7.8:1 · `accent`/`paper` 5.7:1 · `accent`/`surface` 5.1:1
- Dark: `ink`/`paper` 14.1:1 · `ink-muted`/`paper` 7.1:1 · `accent`/`paper` 8.0:1 · `accent`/`surface` 7.3:1

Every pair that carries meaning clears 4.5:1. `rule` is 1.5:1 by design: it is a drawn hairline
inside a picture, never a boundary that has to be perceived.

## 3. Typography

The README's type is GitHub's, at every size, and we do not control it. `# Pratik Behera` renders in
GitHub's system stack at GitHub's scale; body text is 16px at their line height; there is no
webfont, no size override, no letterspacing. Any design note that claims otherwise is fiction, so
none is given here. The levers we actually have are structural:

- Sentence case everywhere; no ALL-CAPS headings or labels.
- Short paragraphs. GitHub's column runs past 1000px, so a five-sentence paragraph becomes an
  unreadable 140-character measure. Two or three sentences, then a break.
- Bold for one phrase per section at most. No italics as decoration.
- No type inside images. The name is carried by a real `h1` — selectable, searchable, read aloud by
  a screen reader — and that is the only carrier it needs.

The artwork has a type direction even though it has no type: it is set like a hairline serif, with
two stroke weights only, 0.75px and 2.5px, and nothing in between. The contrast between those two
weights is the whole voice. No mid-weight, no gradient, no outline stroke.

If a wordmark is ever needed for an export outside GitHub, it is set in the same two-ink system and
it never replaces the text heading. There is no image-based wordmark in the README.

## 4. Spacing and rhythm

- **Column.** GitHub caps README content near 1012px. Author the hero at 1600×520: 1.6× headroom for
  dense displays. On a 375px phone a `width="800"` image renders ~343px wide and ~111px tall — that
  is the size the plate was composed for, not an afterthought.
- **Gaps.** Exactly one blank line between blocks. No stacked `<br>`, no `<p align="center">`, no
  `&nbsp;` spacers — GitHub collapses them unpredictably and they leave holes on narrow screens.
- **Separators.** A Markdown `---`, once between major movements, three in total. GitHub draws it in
  its own border token, so it is correct on both themes for free. Never a 1px PNG rule: a fixed hex
  hairline is wrong on one theme and blurs on HiDPI.
- **Alignment.** Everything left-aligned. Headings, prose and covers share one left edge; the hero
  is full-bleed and has no edge to align. Nothing is centered, ever.
- **Page order.** Hero → `# Name` → one-line tagline → what I build → selected work → contact.
  The plate first, the name as its caption, the way a frontispiece works.
- **Image widths.** Two widths only: hero and covers both span the column, declared `width="800"`
  and `width="560"` so each is a fixed, predictable size rather than natural-width. Never mix
  other widths, never float two covers side by side.

## 5. Hero concept

A section through a core sample: nine beds of rock cut on one plane, wedging against each other,
with two beds breaking off short in mid-air, a measuring staff, and a single verdigris vein.

**Composition.** The mass occupies 79% of the width and 74% of the height (x 300–1600, y 44–430 of
1600×520). What remains is a deliberate margin — 19% at the left, 17% at the bottom — not half the
canvas. The verdigris vein sits at 46% of the height, which is where the eye comes to rest without
competing with the name beneath the plate.

**The beds are not parallel.** Each bed's top edge takes the previous bed's slope, so the stack stays
continuous while thickness swings from 10px to 76px across the width: beds swell, thin, and one
channel nearly pinches out. This is the single detail that separates a geological section from a bar
chart, and it is why the plate could not be flattened when it was redrawn for phones.

**Why it is identity and not wallpaper.** It is a slice through many thin layers that only make
sense as one object — the portfolio argument, drawn once, without a caption. It is not a terminal,
a laptop, a globe, a network graph or a glowing machine; those are the wallpapers of people who
have not decided what they are about.

**Scale floor.** Nothing that carries meaning is thinner than 2.0px at 1600px wide: structural rules
are 2.5–3.0px, hatch strokes 2.4–2.6px at 5.0–8.0px spacing, the smallest bed is 10px. Downscaled
4.6× to 343px — the width a 375px phone gives a `width="800"` image — the plate still reads as a
bold stratified block with a green vein, not as texture. Verified at 343, 400 and 800px. Do not
reintroduce hairline engraving to make it look richer at 1600px; it dies on the device most people
will actually use.

## 6. Project cover treatment

- Real screenshots only, captured from the running app. Never a mockup, never invented UI, never a
  re-creation of a screen the code does not produce.
- Export at **1120px wide**, and let the height fall where the source's aspect puts it. No crop
  (never remove UI that explains the product), no pad, no 16:10 normalization, no squash. A screenshot
  of a tall page is allowed to be tall; a set of covers that share a width but not a height is the
  honest set.
- **No mat and no fill behind a screenshot**, with one documented reversal. A mat is a fixed hex, so
  it is wrong on one of the two GitHub themes and it invents a background the product does not have.
  The exception is a capture whose own ground is indistinguishable from GitHub's canvas: the AI Code
  Mentor app is dark-only (`#0D1117` interior, 98.9% of pixels below luma 40), no light-theme capture
  exists in the repo or on the deployed site, and without help it reads as a missing image in dark
  mode. That one cover is mounted on warm paper `#F1ECE2` with a 40px margin, so it reads as a
  screenshot on a page rather than a hole. The user asked for this reversal explicitly; it applies to
  that cover only, and it is why the mat is not a general licence to add backgrounds.
- One exception, and only when it earns its pixel: a **1px hairline** on the image's own outer edge.
  It defines the edge; it does not claim a background. The test is whether it separates the image
  from the page, not whether it matches the theme — `#C9C0AF` measures 1.8:1 against `#ffffff`
  (a visible keyline) and 10.5:1 against `#0d1117`, so it works on both and is what all three covers
  use. `#38342C` is not used: it is 1.53:1 on `#0d1117`, which is invisible, and a near-black capture
  framed in it reads as a broken image on a dark profile.
- Crop the captured page scrollbar out of the right edge rather than shipping it: track, thumb and
  arrows are browser chrome. Both current captures lose only empty page margin, so no interface goes
  with it.
- The README declares these at `width="560"`, exactly 2× of 1120, so they are crisp on retina
  without being heavy on the wire.
- No browser chrome, no drop shadows, no rounded corners, no device frame, no annotation arrows.
- If the app itself is dark-only or light-only, ship two variants through the same `<picture>`
  pattern rather than forcing a false theme.
- Every cover is followed by one sentence in plain language saying what the tool does and who it is
  for. A cover is never the only description of a project.

## 7. Prohibited

- Terminals, console windows, shell prompts, blinking cursors.
- ASCII art, box-drawing text, banner lettering made of characters.
- Typing SVGs, animated marquees, any self-typing text.
- Stats cards, streak counters, follower counts, "profile views", trophy or rank widgets.
- Badge walls. Zero badges; a single test-status badge under a project heading only if it reports
  something that can fail.
- Skill icon grids and logo walls. Skills are a sentence, not a grid.
- Artificial contribution graphs, pseudo-commits, backdated activity.
- Emoji as decoration, "New ✨" markers, sparkle glyphs.
- Noise, grain overlays, gradient meshes, glows, glassmorphism, neon, cyberpunk, purple-blue
  gradients, hacker green.
- Centered text, centered headings, full-width prose paragraphs.
- Text, letterforms or legible glyphs inside any artwork, and any image that carries information the
  surrounding text does not also carry.

## 8. Asset manifest

| File | Purpose | Pixels | Format |
|---|---|---|---|
| `assets/hero/hero-light.png` | Hero plate, light theme | 1600×520 | PNG |
| `assets/hero/hero-dark.png` | Hero plate, dark theme, identical geometry, inverted values | 1600×520 | PNG |
| `assets/hero/render-hero.ps1` | Renders both plates deterministically | — | PowerShell |
| `assets/projects/ai-code-mentor.png` | Cover, AI Code Mentor (cropped, mounted on paper) | 1120×541 | PNG |
| `assets/projects/roasttube.png` | Cover, RoastTube (scrollbar cropped) | 1120×708 | PNG |
| `assets/projects/specwise.png` | Cover, SpecWise (scrollbar cropped) | 1120×784 | PNG |
| `assets/projects/normalize-covers.ps1` | Builds the three covers from their sources | — | PowerShell |
| `docs/DESIGN.md` | This spec | — | Markdown |

Portable AI has **no cover** and no row here: it is carried as a text-only entry. See §9.

The two hero plates are one composition rendered twice from the same geometry, never two designs:
`assets/hero/render-hero.ps1` rebuilds both from fixed coordinates and produces byte-identical
output on every run, so the theme switch can never drift. The verdigris vein stays at the same y in
both files.

```pwsh
pwsh -NoProfile -ExecutionPolicy Bypass -File assets\hero\render-hero.ps1
pwsh -NoProfile -ExecutionPolicy Bypass -File assets\projects\normalize-covers.ps1
```

Cover heights differ on purpose: each is up to 1120px wide at its source's own aspect, declared in
the README at `width="560"` (2×). They are not a uniform grid and should not be padded into one.
Nothing is ever upscaled past its source pixels.

PNG over JPEG: flat artwork compresses well and JPEG ringing ruins hairlines and UI text. Every file
here is under 400KB; the largest is 207KB.

## 9. Known limits

- **The hero is line-and-fill, not diffusion-generated.** It is drawn by
  `assets/hero/render-hero.ps1` with .NET GDI+ — filled polygons, ruled lines, four colors. The image
  generator was unavailable (no billed image model on the account, no subscription image model), and
  a deterministic renderer was the honest substitute: it guarantees the exact palette, an exact
  1600×520 canvas, no pseudo-text artifacts, and byte-identical regeneration. What it costs is
  surface: the plate has no brushwork, grain or photographic depth. If a funded image model becomes
  available, re-run the brief in §5 through it — the geometry described there is the target.
- **Portable AI has no cover on purpose.** Its only asset is a promotional 3D render: perspective
  grid floor, volumetric bloom under the stick, an "OFFLINE" pill and a terminal line
  (`$ run-ai.bat → http://127.0.0.1:8080`) baked in. The bloom is the stick's key light, so it cannot
  be cropped away without cropping the product, and cropping the pill and the command line leaves a
  floating object on a grid — a stock-looking render beside three real UI screenshots. That is what
  §7 forbids and what the profile's "these are real tools" argument cannot carry, so the project is
  text-only until someone captures the real launcher. Do not add a substitute image.
- **`ai-code-mentor.png` is a pre-run state and is mounted on paper as a result.** The capture was
  taken before anything was executed: the editor holds three lines of Python, the output panel still
  says output appears after a run, and the mentor panel carries one faint note ("your code executed
  cleanly…") that is barely legible at 560px. Two captures exist — the 1919×995 PNG and a different
  1600×830 WebP with a "Sign in" control and two lines of code — and both are dark; the deployed site
  serves byte-identical files, so no light-theme capture exists anywhere. Since a dark plate on a
  dark page reads as a missing image, this cover alone is matted on `#F1ECE2` (§6) and exported at
  1120×541. A better capture would show the product working: a deliberate runtime error in the
  editor, its traceback in the output panel, and a mentor hint pointing at the failing line without
  giving the answer. Until then this cover undersells the project and should be the first replaced.
- **`roasttube.png` and `specwise.png` had the browser scrollbar baked into the right edge.** The
  captures included a 15px track with an arrow and thumb (RoastTube) and a 12px custom bar
  (SpecWise). Both were cropped off with the page margin only — no interface was lost — so the
  covers now end at the app's own edge, which is what §6 requires.
- Covers were scaled from the sources as found. All three are downscales; nothing is upscaled past
  its native pixels.
