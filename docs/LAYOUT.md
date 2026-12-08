# LAYOUT — GitHub profile README structure

Owner: `ui-designer`. Scope: section order, vertical rhythm, markup idioms, responsive and theme
behavior, accessibility contract. **Not** in scope: palette, typeface, logo, hero art (identity
specialist). No CSS, no JS, no widgets — GitHub strips all of it.

Copy marked `[OWNER COPY]` must be written by the repository owner. Never invent it.

## 1. Page order — exact heading text

Literal strings. One `H1`. Four `H3`s, only for the four projects.

1. `# Pratik Behera`
2. `## About`
3. `## Selected Work` — children `### AI Code Mentor`, `### RoastTube`, `### SpecWise`, `### Portable AI`
4. `## Also Built`
5. `## Toolbox`
6. `## Current Focus`
7. `## How I Work`
8. `## Contact`

Projects are H3 because they are children of `Selected Work`, not siblings. Never skip a level, never
number sections, no table of contents — the page is short enough to scroll.

## 2. Section contracts

Each line: purpose → markup → spacing. "Rule" means `---` on its own line, blank line either side.

**Hero** — name and identity in one screenful → `<div align="center">` holding H1, `<br>`, tagline,
`<br>`, one link line, optional `<picture>` banner, then `</div>`; nothing else inside the div → rule
after it.

**About** — what kind of tools these are and who they are for → two plain paragraphs, max two
sentences each, no list, no image → rule before.

**Selected Work** — four projects, each a miniature product showcase → one H3 + one `<img>` + one
explanation sentence + one stack sentence + one link line per project (skeleton in §4) → rule before.
Between cards use no rule and no `<br>`; the H3 separates them. One blank line around each block.

**Also Built** — three secondary projects in one compact line, so the page stays short → one paragraph
naming VoiceShield, Universal Video Downloader and Port Scanner GUI in prose, plus optional `<details>`
(§6) → rule before.

**Toolbox** — the technologies, as prose, because badge and icon walls are prohibited → two or three
sentences grouped by area ("Python for most of it; … for the interfaces; … for the plumbing"), names
derived from each repository's manifest before writing a word. No images, no table → rule before.

**Current Focus** — what is being built right now → one paragraph, one or two sentences, present
tense, `[OWNER COPY]` → rule before.

**How I Work** — three principles grounded in the existing tagline → unordered list, exactly three
items, one line each, no emoji; the items are the tagline's three clauses in order → rule before.

**Contact** — how to reach him → one sentence with descriptive inline links (§5) → rule before, and
nothing after it. No closing rule.

**Vertical rhythm rule, whole file:** GitHub gives no margin control. Exactly one blank line between
every block, always; consecutive blank lines collapse and add nothing. `<br>` only inside the hero,
never twice in a row. Every section boundary is one `---`, blank line above and below.

## 3. GitHub-safe markup idioms

### 3.1 Theme-aware image — supported

GitHub renders `<picture>` / `<source media>` / `srcset` in READMEs and picks the variant from the
viewer's theme setting. The older `#gh-dark-mode-only` URL-fragment trick is deprecated — do not use it.

```html
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/hero/hero-dark.png">
  <img src="assets/hero/hero-light.png" alt="" width="800">
</picture>
```

- Exactly two variants. The light one is the `<img>` `src` because it is the fallback.
- `width` goes on the `<img>`, never on `<source>`. `height` is unreliable across renderers — omit it.
- `alt` is mandatory; `alt=""` only for a purely decorative banner, which is the intended use here
  because the name is already real H1 text.
- The light fallback must be complete alone: `<picture>` does not render in the GitHub mobile app,
  in editor previews, or on npm/PyPI mirrors of the file.

### 3.2 Centering without CSS

```html
<div align="center"> ...HTML only... </div>
```

`align` accepts only `left`/`center`/`right`; every `style` attribute is stripped. Markdown inside the
div is not reliably parsed — keep it HTML-only or close the div and continue after a blank line. Use
it for the hero and nowhere else.

### 3.3 Image that never overflows

```html
<img src="assets/projects/roasttube.png" alt="RoastTube: a video player beside a scrolling list of generated roasts." width="560">
```

Always declare `width` (§7) and descriptive `alt` (§8). Never `style`, never `height`, never a
percentage, never an image in a table cell.

### 3.4 Section separator

```markdown
---
```

One per section boundary. Trap: `---` directly under a line of text with no blank line becomes a
setext H2 underline, not a rule. Never two rules in a row, never inside the hero div, never the
first or last line of the file.

### 3.5 Table — none

No table anywhere in the README. A two-column card table squeezes each screenshot to roughly 150px on
a 375px phone and the mobile app scrolls tables horizontally instead of stacking them; no CSS exists
to collapse columns. H3 headings plus prose do the same compositional work at every width.

## 4. Project showcase pattern

**Chosen: stacked left-aligned blocks, screenshot above text, one H3 per project.**

Rejected: two-column table (image left, text right). It fails at 375px — the cell cannot shrink
below the image's intrinsic size without CSS, so the row overflows or the text column becomes a
three-word ribbon — and the mobile app turns it into a horizontal scroller that hides cards 3 and 4.
Stacked blocks need zero markup change to become one column: at 375px the 560px screenshot scales
down to the 343px column and its text wraps underneath, with nothing hidden off-screen.

```markdown
### AI Code Mentor

<img src="assets/projects/ai-code-mentor.png" alt="AI Code Mentor: a code editor pane beside a chat panel answering a question about the selected function." width="560">

A local-first mentor that reads a repository and answers questions about the code in front of you.

Built with Python, FastAPI, a React front end, and a vector store for retrieval.

[Source on GitHub](https://github.com/Goku-py/ai-code-mentor)
```

Replace the slug with the real one or delete the link line if the project has no public repository.
Two links maximum; if there is a second, put it in the same sentence. Never invent a live-demo URL.

## 5. Contact section — ready to paste

```markdown
## Contact

I answer questions on [LinkedIn](https://linkedin.com/in/pratikbehera21) and post what I am building on [X](https://x.com/Goku7xis). The code is on [GitHub](https://github.com/Goku-py).
```

There is no verified email, site or location, so none appears. If a channel is removed, delete its
clause and re-read the sentence: never leave a label with no link, never print `Email: —`. One
sentence, one line, always last.

## 6. `<details>` — one use only

Inside **Also Built**, and only when verified one-sentence descriptions exist for the three secondary
projects. It keeps the page short and rewards a curious reader.

```html
<details>
<summary>What the other three do</summary>

VoiceShield: [one sentence]. Universal Video Downloader: [one sentence]. Port Scanner GUI: [one sentence].

</details>
```

Must stay visible without expanding: the `## Also Built` heading, the single line naming all three,
and the fact that more exists — the `<summary>` says so plainly. The blank line after `<summary>` is
required or the body renders as raw Markdown. If any description is unverified, drop the `<details>`.

## 7. Mobile-first constraints

README column is ~880px on desktop and ~343px usable at 375px. GitHub's stylesheet caps every image
at container width, so `width` is an upper bound, and it still sets the intrinsic size that stops a
2x export from rendering huge on a large monitor.

Hero banner `width="800"` exported 1600px; project screenshot `width="560"` exported 1120px (2x for
crisp phone rendering). Nothing else is an image. Never wider than 900, never inside a table cell.

What breaks on GitHub mobile, therefore avoided: side-by-side tables (horizontal scroll), images in
table cells (overflow rather than scale), long unbroken URLs as link text (forces horizontal scroll),
`<details>` with Markdown touching the `<summary>` line, and `<svg>`/`<iframe>`/`<script>`/`<style>`
(stripped, leaving an empty gap).

Long-line rule: at 375px about 38 characters fit per rendered line, so each explanation and stack line
stays under 120 characters. Longer copy becomes a second paragraph, not a taller card.

## 8. Accessibility contract

- **Alt text, per image.** Every `<img>` has `alt`. Hero banner is decorative → `alt=""`, which is
  correct rather than missing. Every screenshot → a sentence describing what the screen shows, never
  the filename, never "screenshot".
- **Link text is descriptive.** "Source on GitHub" is fine inside a card whose H3 names the project;
  the hero line uses destination names. Never "here", "this", or a bare URL.
- **Heading hierarchy.** One H1, seven H2s, four H3s, no skipped levels, no heading used for emphasis.
- **Nothing by color or image alone.** Theme-aware images carry no unique content — the light
  fallback is complete. Project identity, stack and status are always text, and nothing relies on
  hover, which GitHub cannot deliver.
- **Reading order.** DOM order equals visual order: name, tagline, links, then sections.

## 9. Light/dark beyond the hero

Screenshots have their own baked background, so they are composed for both themes rather than styled:

- Export each on a neutral surface between GitHub's light and dark canvases, with a 1px mid-grey frame
  baked in, so the frame reads on white and on `#0d1117`. The color owner supplies exact values.
- Never a transparent-background screenshot with dark text (vanishes in dark mode), never a pure
  white canvas (a glaring rectangle on a dark page).
- A second theme-aware variant per screenshot only if the color owner ships both exports; it doubles
  the asset count for little gain, so the single neutral export is the default.
- Everything that can be text is text. No image holds the only copy of a name, stack or link.

## 10. Asset contract

`assets/hero/hero-light.png`, `assets/hero/hero-dark.png` and three project covers,
`assets/projects/{ai-code-mentor,roasttube,specwise}.png` — all relative, all committed,
all local, so the page reads complete with every external service offline. Portable AI has no
cover. The README declares `width="560"` for each cover, a 2x export at 1120px wide. No remote
hosts, no shields, no stats endpoints. Links point only at real `github.com`, `linkedin.com` and
`x.com` URLs, and a link to another file must be absolute `https://github.com/Goku-py/...` to
survive raw rendering.
