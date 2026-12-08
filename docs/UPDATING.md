# UPDATING.md — keeping this profile current

This note is for the repository owner. It records where each piece of copy lives and the
few rules that keep the page correct on GitHub, in dark mode and at 375px wide.

## Files

- `README.md` — the rendered profile. Every word the visitor reads is here.
- `docs/CONTENT.md` — the fact inventory and approved wording. Change a fact here first.
- `docs/LAYOUT.md` — section order, markup idioms, accessibility contract.
- `docs/DESIGN.md` — palette, hero concept, prohibitions, asset manifest.
- `assets/hero/hero-light.png`, `assets/hero/hero-dark.png` — the theme-aware banner.
- `assets/projects/<slug>.png` — one cover per project with a real screenshot; Portable AI has none.

## Where each piece of copy lives

- **Hero** — top of `README.md`, in this order: `<picture>`, `# Pratik Behera`, the identity
  line, the introduction, the link line. Leave one blank line between each element.
- **About** — the two paragraphs under `## About`. Two paragraphs, two sentences each.
- **Selected Work** — one block per project under `## Selected Work`: `### Name`, `<img>`,
  explanation sentence, problem sentence, three capability bullets, `Built with ...` stack line,
  one rationale sentence, link line. The blocks carry no `---` between them.
- **Also Built** — the one naming paragraph plus the single `<details>` block.
- **Toolbox** — two prose paragraphs, grouped by area. Never a list, never a grid of logos.
- **Current Focus** — one paragraph, present tense, one or two sentences.
- **How I Work** — exactly three list items, one line each.
- **Contact** — one sentence with descriptive links, and it is the last line of the file.

Sections are separated by exactly one `---` with a blank line above and below. There are seven
rules, one before each `##` section. Never a rule as the first or last line.

## Regenerating the hero pair

```
pwsh -File assets\hero\render-hero.ps1
```

The script draws both plates from one set of coordinates, so light and dark differ only in ink
values. It needs PowerShell 7 with `System.Drawing` and no network. Re-run it after editing the
palette, then redraw both plates together — one plate alone makes the theme switch jump. Output
is 1600x520 PNG, declared as `width="800"` in the README.

Hex values live in `docs/DESIGN.md` section 2; update that document in the same change.

## Swapping a project screenshot

1. Capture the running app, then export at **1120px wide**, PNG.
2. Keep the capture's own background; do not compose a mat or a surface behind it. Add a 1px
   hairline only when that background does not separate from the page. `assets\projects\normalize-covers.ps1`
   applies the measured frame color, `#C9C0AF`, which separates from both `#ffffff` and `#0d1117`.
3. Keep the honest aspect ratio of the capture. Do not pad or crop it to a fixed shape.
4. Overwrite `assets/projects/<slug>.png`. The README's `width="560"` and the path do not change.
5. Re-read the `alt` attribute against the new image. It must describe what the screen shows, as
   a sentence, never the filename and never the word "screenshot".

## Adding a project

Copy one whole block under `## Selected Work`, then change seven things: the `###` name, the
`<img src>` path and `alt`, the explanation sentence, the problem sentence, the three capability
bullets (exactly three, so the cards stay the same height), the stack line and the rationale.
Then update the link line.

Keep the heading at `###` — projects are children of `## Selected Work`. Three covers is the
practical limit before the page stops being scannable; move the weakest project to `## Also
Built`. A project with no honest screenshot gets no cover at all, as Portable AI does. Every
image needs a descriptive `alt`, and `width="560"` goes on the `<img>`, never on `<source>` and
never as a percentage.

A project with no public repository gets no "Source on GitHub" link and no placeholder text.
Delete the clause and re-read the sentence.

## What not to add

- No badges, no shields, no stats cards, streak counters, follower counts or trophy widgets.
- No table anywhere. Tables scroll sideways on the GitHub mobile app and squeeze the copy.
- No `<svg>`, `<script>`, `<style>` or `align` attribute: GitHub strips them and leaves a gap.
- No emoji, no "New" markers, no animated or self-typing anything.
- No email, phone number, location, resume or personal domain. None of them is verified, and the
  Contact section says only what can be answered.
- No skill percentages, proficiency bars or logo walls. The Toolbox is a sentence.
- No performance claim, user count or adoption figure that a file cannot back up.

## Link rule

Links to other files in this repository must be absolute:

```
https://github.com/Goku-py/Goku-py/blob/main/docs/CONTENT.md
```

A relative path such as `docs/CONTENT.md` works in the rendered page and breaks when the raw file
is read on npm, PyPI, an editor preview or a mirror. Links to other sites stay as they are; link
text is always descriptive, never "here" and never a bare URL.

## Before committing

- Every `src` and `srcset` path resolves to a committed file.
- `# ` appears once, `## ` seven times, `### ` four times, and no level is skipped.
- No line renders broken at 375px: card sentences stay under 120 characters.
- The light plate and every cover are readable on both GitHub themes without switching.
