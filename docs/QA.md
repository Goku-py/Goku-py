# QA — GitHub profile README

**Verdict: FAIL.** The page ships three `alt` sentences that describe screens the screenshots do not
contain, plus one engineering claim ("a boundary test fails the build") that the repository
contradicts; everything mechanical — paths, markup, headings, prohibited elements — passes.

Reviewed copy: `README.md` (137 lines). Reviewer did not write this file and did not edit it, the
assets, or the docs. Only this report was added.

Method: PowerShell inspection of the working tree; pixel sampling with `System.Drawing`; the four
images opened at native size, 2× and 4× in the in-app browser; a local HTML approximation of
GitHub's reading column rendered at 880px and 375px in both themes. Commands and measurements are
quoted inline. Nothing was installed, no network was used, no git operation was run.

---

## Blockers (must fix before publish)

### B1 — `README.md:28` · the AI Code Mentor alt describes a hint that is not in the picture

> `alt="AI Code Mentor: a code editor holding a Python function beside a hint panel that points at the failing line without giving the answer."`

The image (`assets/projects/ai-code-mentor.png`, 1120×496) shows:

- an editor containing `print("Hello World")`, `# Try making an intentional mistake here`,
  `# my_var = 10 / 0` — a top-level call and two comments, **no function definition**;
- an empty editor surface below them;
- a panel titled **STANDARD OUTPUT & CODE ISSUES** whose only text is
  "Outputs and issues will appear here when you run code.";
- a panel titled **AI MENTOR FEEDBACK** whose body is empty dark surface at 4× (inspected), with one
  dim placeholder line at most.

There is no hint, no highlighted line, no error output, and nothing "points at the failing line".
"Beside" is also wrong: the two panels sit *below* the editor. The alt is the only description a
screen-reader user receives, and it asserts the product's headline behaviour on a screen where the
product has not run.

### B2 — `README.md:46` · the RoastTube alt describes a report that is not in the picture

> `alt="RoastTube: a roast report with the cited evidence listed under each claim."`

`roasttube.png` (1120×700) is the **landing page before any scan**. Read at 2×:

- headline: "Your YouTube taste has opinions. Let's hear them.";
- "A report needs a Google account this deployment has been allowed to read, so the scan asks you to
  connect first. Nothing is read until you do.";
- card "01 — THE VERDICT · PREVIEW · —/100 · The number lands here once your own library has been
  scanned."; cards "02 — THE READING", "03 — THE LABEL".

There is no roast, no claim, and no evidence list. The one thing the alt asserts is the exact thing
the screenshot is waiting to receive.

### B3 — `README.md:64` · the SpecWise alt describes a result that is not in the picture

> `alt="SpecWise: a recommendation result that explains why one laptop scored highest for the quiz answers."`

`specwise.png` (1120×778) is the **homepage**: "Buy the laptop your work actually needs.", the
catalog snapshot (349 machines / 2,652 prices / 6 regions), a "SCORE ANATOMY" teaser showing weights
W 0.65 · C 0.20 · V 0.15, and six "SELECT A STARTING POINT" tiles. No laptop is named, nothing is
ranked, no quiz answers appear.

**Why these are blockers rather than nits.** All three fail the same way — the alt was written from
the intended flow before the captures were finalised — and the page's whole argument is
"I care about what a tool refuses to claim as much as what it does" (`README.md:20`) and
"Refuse to claim what the data cannot show" (`README.md:129`). Publishing accessibility text that
invents a UI state is the failure the page says it exists to avoid. Re-read each alt against the
pixels, or re-capture the screens the alt describes. (If the owner decides alt prose is
cosmetic, B1–B3 become defects and the verdict becomes PARTIAL; the factual problem does not go away.)

---

## Defects (should fix)

**D1 — `README.md:58` · "a boundary test fails the build" is contradicted by the repo.**
`yt_roast/package.json` defines `"build": "next build"` and `"test": "vitest run"`; there is no
`prebuild` script, no `vercel.json`, and no `.github/workflows` in the project. The boundary test does
exist (`yt_roast/tests/unit/ai-boundary.test.ts:173`,
`app-boundary.test.ts:146`, both matching `NEXT_PUBLIC_`), but nothing wires it into the build. As
written it is `npm test`, not the build. Either say "a boundary test fails if…" or wire the test into
the build. (A Vercel project-level build command could exist outside the repo; nothing in the files
supports it.)

**D2 — `README.md:28` + `assets/projects/ai-code-mentor.png` · the flagship cover is mostly empty.**
Roughly two thirds of the 496px height is blank editor surface and two blank panels; the content is a
header row and three short code lines. At the declared `width="560"` it renders 560×248 and reads as
a black slab; at 343px it is an unreadable black band (measured below). In dark mode it is worse: the
image's own interior samples `#0D1117` — byte-identical to GitHub's dark canvas — and, with a
`#38342C` 1px edge, the lower half merges into the page. `docs/DESIGN.md:203-211` already records
this as a compromise. It is the first cover a visitor sees and the weakest thing on the page.

**D3 — `README.md:123` · "Current Focus" opens with an undefined proper noun and version strings.**
"NEXTRIX is at v0.10.3-beta with a v0.11.1-beta working tree…" is the first mention of NEXTRIX
anywhere on the page. It is never introduced, never linked, and the reader has no idea what an "AME
Wizard load" is. Either one clause of context ("NEXTRIX, a Windows configuration playbook I am
writing") or move it out.

**D4 — `README.md:105` · "built with a team" is not in the evidence.**
`Voicesheild/voice-shiled/README.md:6` says "Research prototype - Department of Data Science, ACE
Engineering College. Current version: v0.9.0." It never mentions a team. The only indirect support
is the git remote `https://github.com/ahmed-ali-18/voice-shield.git`, which does imply a second
owner. Defensible; not sourced. On this page that matters.

**D5 — `README.md:117` · the Toolbox is a 350-character wall.**
Four sentences, one paragraph, no break; it renders as ~6 dense lines at 880px and ~11 at 343px, and
it is the only block on the page with no structure. It also mixes "most of the code is…" with a
deployment list and a learning list. `docs/DESIGN.md:59-61` asks for "two or three sentences, then a
break" precisely to avoid this. Split into two paragraphs (languages/interface vs data/shipping, then
what you are learning) — no new claims needed.

**D6 — `README.md:123` · "static gates pass" flattens a known failing run.**
`Tweaks/NEXTRIX/README.md:87` says the static checks pass (validator 286/0/0; generator 24 files, 0
errors, **8 warnings**) and the full gate is **22 bounded runs, 21 PASS + 1 known non-admin
`Test-NX06` fail**. "Static gates pass" is true of the validator and quietly drops the failure and the
warnings — on a page whose NEXTRIX paragraph exists to show restraint about exactly this.

**D7 — docs have drifted from the README, and from each other.** The README is not at fault in most
of these, but `docs/UPDATING.md:9` makes CONTENT.md the source of truth, so they should be reconciled
before the next edit:

- `docs/CONTENT.md:154,262` say the RoastTube source URL is "none verified"; `README.md:60` publishes
  `https://github.com/Goku-py/roast-tube` and `yt_roast/.git/config` proves it is correct.
- `docs/CONTENT.md:214` approves "Currently exploring — C, Three.js, GSAP, shadcn/ui, Postman,
  Figma"; `README.md:117` ships "C, Three.js, Framer Motion, Figma, Postman". Framer Motion is
  `tier: "exploring"` in `Portfolio/src/lib/data/tech-stack.ts:79`, so the README is defensible; the
  approved copy is stale.
- `docs/LAYOUT.md:29` prescribes a `<div align="center">` hero with `<br>` separators;
  `docs/DESIGN.md:82-83` says "Everything left-aligned… Nothing is centered, ever"; the README does
  neither (no div, no `<br>`).
- `docs/DESIGN.md:30-34` shows a `<picture>` with **two** `<source>` elements; `docs/LAYOUT.md:70` and
  the README use **one**. The README is right; DESIGN's sample is wrong.
- `docs/DESIGN.md:80` says separators are "three in total"; the README has seven, which is what
  `LAYOUT.md:59` and `UPDATING.md:29` require.

**D8 — covers carry a visible browser scrollbar.** `roasttube.png` and `specwise.png` both include the
page's vertical scrollbar baked into the right edge (sampled at the `w-1` column; visible as a track
and arrow at 1×). `docs/DESIGN.md:134` forbids browser chrome ("No browser chrome, no drop shadows…"). Crop it out on
the next capture.

---

## Nits

1. `README.md:98` / `100` — heading "Also Built", then the first line begins "Also built:". The echo
   is visible and reads as a mistake.
2. Repetition as a tic: "small" (`8`, `10`, `131`), the audit family (`10`, `18`, `66`), and the
   "X instead of Y" antithesis four times (`30`, `76`, `92` ×2). Each card ends with the same
   rhetorical move, so the four cards start to feel interchangeable — the structure is identical by
   design (`LAYOUT.md:36`), but the prose does not have to be.
3. `README.md:18` restates the name and the role already given on lines 6 and 8 ("I'm Pratik Behera,
   a design engineer…"). One of the two can go.
4. `README.md:54` — source says share **links** are capped at 200 and expire after 24 hours; "share
   cards" is the OG image. Minor.
5. `README.md:100` — three projects and their one-line glosses in a single 144-character sentence,
   immediately before a `<details>` that says the same three things at greater length. Acceptable per
   `LAYOUT.md:156`; still reads twice.
6. `README.md:20` — "how Chrome extensions hold a decision under a failing camera" is mannered
   ("hold a decision"); plain "keep a decision" or "fail closed" would sound more like an engineer.
7. Image weight: 432 KB of PNG for one profile page. 2× is right at the declared 560px, but at 343px
   the covers are 3.3× oversampled — `specwise.png` alone is 207 KB for a 343×238 slot.
8. `docs/LAYOUT.md:187` states a 120-character-per-line rule; 14 README lines exceed it (longest 350).
   Harmless, because Markdown reflows, but it means the rule cannot be used as written as a lint gate.

---

## Claim audit (independent)

Each claim was checked against the project files, not against `docs/CONTENT.md`. Line numbers in the
"where asserted" column are `README.md` unless a file prefix is given.

| # | Claim | Where asserted | Verdict | Source line |
|---|---|---|---|---|
| 1 | Self-description "design engineer" | 8, 18 | **verified** | `Portfolio/src/lib/data/personal.ts:5` (`role: … "Design Engineer"`) |
| 2 | Finishing a B.Tech in Data Science | 18 | **verified** | `personal.ts:11` |
| 3 | AI Code Mentor runs Python, Java, C and C++ (four) | 34 | **verified** — four is correct; the five-language claim lives in the portfolio, not here | `AI Mentor_/README.md:15,23`; contradicted by `Portfolio/…/projects.ts:14,19` |
| 4 | "Docker-isolated runs" | 34 | **verified** | `AI Mentor_/README.md:28,69-70` |
| 5 | Anonymous use with a local draft cache | 36 | **verified** | `AI Mentor_/README.md:27` |
| 6 | Separate runner VM owns Docker | 40 | **verified** | `AI Mentor_/README.md:81-84,90-91` |
| 7 | Host fallback "is refused outside development" | 40 | **verified in code**, stronger than the project README says | `AI Mentor_/app_pkg/config.py:204-209` ("not permitted in Production"); `analyzer/core.py:215` ("refuses to boot") |
| 8 | Stack includes PostgreSQL | 38 | **verified** | `AI Mentor_/README.md:88-89` |
| 9 | Read-only OAuth with PKCE and an encrypted httpOnly cookie | 52 | **verified** | `yt_roast/README.md:15` |
| 10 | 24-hour share cards, capped at 200, 6 scans per account per 10 min | 54 | **verified** (numbers exact; "cards" vs "links" is loose) | `yt_roast/README.md:78-79` |
| 11 | Next.js 16, React 19, Tailwind CSS 4, Vitest, Playwright | 56 | **verified** | `yt_roast/README.md:14,18`; `yt_roast/package.json` next ^16.4.2, react ^19.3.1, tailwind ^4.3.3 |
| 12 | "a boundary test fails the build if a `NEXT_PUBLIC_` variable appears" | 58 | **contradicted** — the test exists, the build does not run it | `yt_roast/tests/unit/ai-boundary.test.ts:173`; `package.json` `"build": "next build"`; no `vercel.json`, no CI workflow → **D1** |
| 13 | Region pricing for six regions | 72 | **verified** — US, IN, GB, DE, CA, AU | `specwise/README.md:36` |
| 14 | Zustand, Prisma, PostgreSQL, Zod, Vitest, Playwright | 74 | **verified** | `specwise/README.md:53-58`; `package.json` zustand ^5.0.15, prisma ^7.8.0, zod ^4.4.3, vitest ^4.1.10 |
| 15 | "The browser never scores… frozen DTO… renders it unchanged" | 76 | **verified** | `specwise/README.md:32-34,76-78` |
| 16 | Portable AI proposes a model from memory/CPU, bundles GGUF + llamafile, one boot script | 86-88 | **verified against portfolio data only** — no project README or clone on disk | `Portfolio/…/projects.ts:41-43` |
| 17 | VoiceShield is "a Department of Data Science research prototype built with a team" | 105 | **partly verified** — department and v0.9.0 are stated; "team" is not | `Voicesheild/voice-shiled/README.md:6`; indirect: `yt…/.git/config` remote `ahmed-ali-18/voice-shield` → **D4** |
| 18 | Lip movement + voice activity + A/V correlation, muted in Google Meet, nothing leaves the machine | 105 | **verified** | `voice-shiled/README.md:16-21,133,235` |
| 19 | Universal Video Downloader: native Windows over yt-dlp/FFmpeg, no account, cloud or telemetry | 107 | **verified** | `yt_downloader/README.md:3,7-12` |
| 20 | Port Scanner GUI: Python/Tkinter, worker pool, live progress, one-click export | 109 | **verified against portfolio data only** — no clone on disk | `Portfolio/…/projects.ts:80` |
| 21 | NEXTRIX v0.10.3-beta, v0.11.1-beta working tree, no live AME load or hardware apply recorded | 123 | **verified** | `Tweaks/NEXTRIX/README.md:85,87,25` |
| 22 | NEXTRIX "static gates pass" | 123 | **partly contradicted** — 8 generator warnings and 21/22 runs pass | `Tweaks/NEXTRIX/README.md:87` → **D6** |
| 23 | "Most of the code is Python, TypeScript, JavaScript and SQL" | 117 | **unverifiable offline** — no LOC aggregate exists; the four are `production` in the site data | `tech-stack.ts:69-72` |
| 24 | Docker, GitHub Actions, Vercel, Render and Git ship it | 117 | **verified** | `AI Mentor_/README.md:140` (Vercel + Render), `…/projects.ts:21` (CI on every push), `tech-stack.ts:97-103` |

No version number in the README is wrong. The language count is right (four, not the portfolio's five).
The one hard contradiction in the copy is #12.

---

## Link inventory

| URL | Type | Link text | Local evidence | Notes |
|---|---|---|---|---|
| https://ai-mentor-tech.vercel.app | live demo | "AI Code Mentor live demo" (12), "Live demo" (42) | `AI Mentor_/README.md:7`; `projects.ts:29` | descriptive |
| https://specwise-tech.vercel.app | live demo | "SpecWise live demo" (12), "Live demo" (78) | `projects.ts:72` **only** — the project README shows a screenshot, not the URL | descriptive; weakest evidence of the ten |
| https://roast-tube-vert.vercel.app | live demo | "RoastTube live demo" (12), "Live demo" (60) | `yt_roast/README.md:10` | descriptive |
| https://github.com/Goku-py | profile | "GitHub" (12, 137) | `personal.ts:18` | descriptive |
| https://linkedin.com/in/pratikbehera21 | profile | "LinkedIn" (12, 137) | `personal.ts:19` | descriptive |
| https://x.com/Goku7xis | profile | "X" (137) | `personal.ts:20` | descriptive |
| https://github.com/Goku-py/AI-Mentor | repo | "Source on GitHub" (42) | `AI Mentor_/.git/config`; `AI Mentor_/README.md:37`; `projects.ts:30` | descriptive in card context |
| https://github.com/Goku-py/roast-tube | repo | "Source on GitHub" (60) | `yt_roast/.git/config` remote | descriptive; **CONTENT.md is wrong that it is unverified** |
| https://github.com/Goku-py/SpecWise | repo | "Source on GitHub" (78) | `specwise/.git/config`; `specwise/README.md:101`; `projects.ts:73` | descriptive |
| https://github.com/Goku-py/Portable-AI | repo | "Source on GitHub" (94) | `projects.ts:51` **only** — no clone, no project README | descriptive; cannot confirm the repo exists offline |
| https://github.com/Goku-py/Port-Scanner-GUI | (not linked) | — | `projects.ts:93` | correctly omitted (`CONTENT.md:266` says visibility is unconfirmed) |

No "here", no "this", no bare URL, no link text that fails to name its destination in context
(`LAYOUT.md:194` permits "Source on GitHub" under a named H3). Ten URLs, no duplicates beyond the
deliberate hero/contact repeats.

---

## Prohibited-element audit

Counts over the whole file (case-insensitive, raw text):

| Pattern | Count | Assessment |
|---|---|---|
| `<table` | 0 | pass |
| `<svg` / `<script` / `<style` / `<iframe` | 0 / 0 / 0 / 0 | pass |
| `align=` | 0 | pass (note: `LAYOUT.md` still prescribes it — see D7) |
| `<div` | 0 | pass |
| `<br` | 0 | pass |
| `shields.io` | 0 | pass |
| `![` (markdown image) | 0 | pass — all images use `<img>` |
| non-ASCII bytes / emoji | **0** | pass |
| `<picture>` / `<source>` / `<img>` | 1 / 1 / 4 | allowed |
| `<details>` / `<summary>` | 1 / 1 | allowed, single use |
| inline code spans / backticks | 1 / 2 (balanced) | pass |
| terminal, console, shell, prompt, cursor, typing, streak, contribution, graph, badge, stats, trophy | 0 each ("prompt" occurs once as a noun: "send a prompt to a cloud") | pass |
| tables, `<hr>`-as-PNG, stats cards, skill grids | none | pass |

No prohibited element is present. This is the cleanest part of the file.

---

## Markdown / HTML validity

- `<picture>` (lines 1–4): one `<source>` with `media="(prefers-color-scheme: dark)"` and `srcset`;
  then `<img src alt="" width="800">`. Structure is exactly what `LAYOUT.md:68-73` requires. `width`
  is on the `<img>`, not the `<source>`; no `height`. **Pass.**
- Tags balanced: `picture`/`source`/`img`×4, `details`/`summary` — 1 open + 1 close each. No unclosed
  tags. **Pass.**
- Setext trap: all seven `---` lines (14, 22, 96, 113, 119, 125, 133) have a blank line immediately
  above **and** below. None is glued to a text line. **Pass.**
- `<details>` (102) → `<summary>` (103) → blank line (104) → body. The required blank line after
  `<summary>` is present. **Pass.**
- Emphasis: 0 asterisks, 2 underscores, both inside the single balanced code span on line 58. No
  stray backticks, no unclosed emphasis. **Pass.**
- No trailing whitespace, no tabs, no double blank lines, file ends with a newline. **Pass.**

The markup is valid. The defects in this file are all semantic.

## Heading hierarchy

```
# Pratik Behera            (6)      H1 ×1
## About                   (16)
## Selected Work           (24)
### AI Code Mentor         (26)
### RoastTube              (44)
### SpecWise               (62)
### Portable AI            (80)
## Also Built              (98)
## Toolbox                 (115)
## Current Focus           (121)
## How I Work              (127)
## Contact                 (135)
```

One H1, seven H2, four H3. No level skipped, no heading used for emphasis, no numbered sections, no
ToC. The four H3s are children of Selected Work, as `LAYOUT.md:11-22` specifies. **Pass.**

---

## Render check (approximation — read the caveat)

Built outside the repo at
`%TEMP%\opencode\gokupy-qa\` (harness + four standalone views), with the README's HTML blocks embedded
verbatim and a stylesheet approximating GitHub's markdown CSS (system stack, 16px/1.5, `h1` 2em with
rule, `h2` 1.5em with rule, `hr` at 0.25em, `img{max-width:100%}`, link blue per theme). The 375px
views use a 375px device column with 16px padding = **343px usable**, matching the target.

Measured in-page (`getBoundingClientRect`), not eyeballed:

| View | column | hero rendered | covers rendered | elements past the column | horizontal overflow |
|---|---|---|---|---|---|
| 880px light | 817px content | 800×260 | 560×248 / 560×350 / 560×389 | 0 | none (`scrollWidth` 985 ≤ 1000 viewport) |
| 880px dark | 817px content | 800×260 | same | 0 | none |
| 375px light | **343px** | 343×111 | 343×152 / 343×214 / 343×238 | 0 | none |
| 375px dark | **343px** | 343×111 | same | 0 | none |

**What each view showed**

1. **880 light.** The strongest view. Cream hero plate at the top, name, tagline, one-sentence
   intro, a single row of five links, then a hairline rule into About. Reading order and rhythm are
   right; the hero is 260px tall so the name still lands in the first screenful. The rules read as
   soft hairlines, not heavy bars. The one thing that jars: the AI Code Mentor cover is a black
   rectangle with an unreadable green "Run Code" dot — the eye reads it as a broken image before it
   reads it as a product.
2. **880 dark.** The dark plate (`#171512` on `#0d1117`) sits quietly on the canvas and the cream
   bands carry it — the theme switch works. Then the two light covers land as bright cream slabs on
   near-black: high contrast, legible, but they pull the eye off the hero. The AI Code Mentor cover
   instead *merges with the page*: its lower half is `#0D1117`, exactly the canvas, so it reads as an
   empty gap with a thin UI strip floating at the top.
3. **375 light.** Fits cleanly. Body text runs ~40 characters, links wrap onto two lines without
   breaking, bullets wrap acceptably ("…C and / C++"). The Toolbox paragraph is a clear ~11-line
   wall. The AI Code Mentor cover is a 343×152 black band in which only the header is faintly legible.
4. **375 dark.** Same composition; the AI Code Mentor cover now disappears into the page almost
   entirely — the clearest instance of "an image that vanishes against the background".

No horizontal scrollbar, no image exceeding the column, no text reduced to a sliver, no section that
reads as a wall other than the Toolbox paragraph.

**What this cannot prove:** GitHub's actual CSS (my rule/spacing values are approximations), real
`<picture>` theme selection (a local file cannot switch on `prefers-color-scheme`; for the dark views I
substituted the fallback `src` with the dark plate, which is *not* how the shipped markup resolves),
the GitHub mobile app, GFM's exact HTML-block parsing, and the rendered result behind a real scrollbar
(my pane had a 15px scrollbar, making 343px the conservative case).

---

## Mobile math (343px usable)

| Image | Declared | Natural | Rendered at 343 | Inside 343? | Information lost |
|---|---|---|---|---|---|
| hero-light/dark | `width="800"` | 1600×520 | 343×111 | yes (attribute is an upper bound; `max-width:100%` wins) | none — decorative, no content |
| ai-code-mentor | `width="560"` | 1120×496 | 343×152 | yes | **all of it** — the UI is already ~82% empty at 1120; at 152px tall the code lines and panel labels are unreadable. The cover contributes nothing a phone user can use. |
| roasttube | `width="560"` | 1120×700 | 343×214 | yes | none material — the headline remains legible; the empty `/100` card stays empty |
| specwise | `width="560"` | 1120×778 | 343×238 | yes | the catalog numbers (349 / 2,652 / 6) become unreadable; "six regions" is carried in the text at line 72, so nothing factual is lost |

Every declared width exceeds 343 and every one scales down correctly; nothing overflows. The hero at
343×111 still reads as a stratified block with the green vein, so `DESIGN.md:110-115`'s legibility
claim holds at the phone width. The only real mobile loss is the AI Code Mentor cover, which is
already the flagged asset.

---

## Editorial read (as a stranger)

**First impression.** Unusually good for a profile README. It opens with an abstract drawing instead
of a banner, a name in plain type instead of a logo, and a sentence that makes a claim ("small,
local-first tools") the four projects then substantiate. It reads like a working engineer's notebook
cover, not a résumé. The five-link row is quiet and useful.

**Does any sentence sound generated?** A few do, and they share a shape. Every card ends with the same
antithesis — "hints instead of answering", "checked against the data instead of trusted", "instead of
failing on the slowest one", "rather than a fixed default". One is a voice; four in a row is a
template. The same is true of the card skeleton: pitch, problem, three bullets, stack,
clever-engineering sentence, two links — four times without variation. The *content* is specific
(this is not a keyword page), but the *cadence* is uniform enough that a careful reader can predict
the next paragraph's job before reading it. The sentences that actually sound like a person are the
ones that are not in the template: "I care about what a tool refuses to claim as much as what it
does", and "reading how Chrome extensions hold a decision under a failing camera".

**Repetition.** "Small" three times; the audit/evidence idea in four different phrasings; "Also Built"
followed by "Also built:"; the About paragraph re-introducing the name and role the hero just gave.
Individually defensible, collectively a little airless.

**Where it is boring.** Two places. The Toolbox (line 117) is the only paragraph that reads like a
keyword list with grammar — it is the section a stranger skims and forgets. And "Current Focus"
(line 123) is written for someone who already knows what NEXTRIX is: version strings, "AME Wizard
load", "static gates". That is the one paragraph where the page stops talking to a visitor.

**Does it read as a generic template?** The *structure* is the standard profile shape (hero, about,
selected work, toolbox, contact), and four identical cards make the middle feel templated. What saves
it is the hero artwork and the refusal/evidence thesis, which are specific to this person and cannot
be swapped into someone else's README. The thesis is the best thing here — and it is also why the
three invented alt texts are the worst thing here.

---

## What I could not verify, and why

- **Any URL is live.** No network. Ten URLs were checked only against local files.
- **That the assets are committed.** `D:\College\Me\Projects\Goku-py` has no `.git`, so "all relative,
  all committed" (`DESIGN.md:216-218`) is unverifiable. If this folder is not the `Goku-py/Goku-py`
  repository, every relative `src` will break on GitHub even though it resolves on disk. Worth
  confirming before publish; I could not.
- **GitHub's exact rendering** — CSS, `<picture>` theme switching, mobile app, GFM parsing. Approximated
  (see the render caveat).
- **Whether Vercel runs the RoastTube tests before `next build`.** Nothing in the repository does; a
  project-level build command could exist outside it. D1 stands either way, because the claim is about
  the repo's build.
- **The RoastTube boundary test's runtime result.** The test exists and reads correctly; I did not run
  `npm test` (dependencies/install not authorised, and not needed to establish D1).
- **Portable AI and Port Scanner GUI.** Neither is cloned locally. Those rows rest on
  `Portfolio/src/lib/data/projects.ts` alone. `github.com/Goku-py/Portable-AI` (line 94) could not be
  confirmed to exist.
- **"Most of the code is…"** (line 117) — no LOC data to aggregate.
- **VoiceShield's team.** No contributor list, only the remote owner.
- **Screen-reader output.** Alt text was judged by reading it against the pixels; no assistive
  technology was run.

---

### Bottom line for the owner

Fix B1–B3 by re-reading each alt against the screenshot (or re-capturing the screens the alt
describes), fix D1 by rewording or wiring the test, re-capture `ai-code-mentor.png` (D2), and give
NEXTRIX one clause of context (D3). Everything structural — paths, `<picture>`, rules, headings,
prohibited elements, mobile sizing — is correct and can ship as-is.

---

# Re-audit — 8 December 2026

Scope: the revised `README.md` (141 lines) and the three regenerated covers. Mechanical checks that
passed on the first pass were re-run only for regression. Sources were re-read, not trusted from the
first pass or from `docs/CONTENT.md`. `README.md:125` was rewritten by another agent during this pass
and was **not assessed** (excluded, as instructed).

## 1. Blocker verdicts

| # | Item | Status |
|---|---|---|
| B1 | `README.md:28` AI Code Mentor alt | **CLOSED** — the new alt is accurate, including the mentor note |
| B2 | `README.md:46` RoastTube alt | **CLOSED** — describes the pre-scan landing page correctly |
| B3 | `README.md:64` SpecWise alt | **CLOSED** — describes the home page, the snapshot and the six tiles correctly |
| D1 | `README.md:58` boundary-test claim | **CLOSED** — now literally true, with no stronger claim |

**B1 — verified against the pixels, including the disputed note.** The first pass cropped the
feedback panel at 4× in the wrong band and concluded it was empty. It is not. A full-panel luminance
stretch at 2× shows, under the `AI MENTOR FEEDBACK` header:

> "Your code executed cleanly. Make sure to include comments so I can verify your logic."

with a sparkle glyph. The new alt — "a Python editor with three lines, one prompting a deliberate
mistake, above an output panel awaiting a run and one mentor note" — matches every element: a Python
editor (the language selector reads `Python`), three lines (`print("Hello World")`, the
"intentional mistake" comment, the commented-out `10 / 0`), the output panel reading "Outputs and
issues will appear here when you run code", and exactly one mentor note. Art direction's claim is
correct and the alt is honest.

**B2.** The image is the landing page with the `Roast my YouTube` CTA, the line "Nothing is read until
you do", and the "01 — THE VERDICT · PREVIEW · —/100 · The number lands here once your own library
has been scanned" card. "Landing page before a scan … a verdict card that shows no score yet" is
exactly right.

**B3.** The image is the home page: `349 MACHINES / 2,652 PRICES / 6 REGIONS`, the score-anatomy
weights (W 0.65 · C 0.20 · V 0.15), and six starting-point tiles (counted: Coding & software, Gaming,
AI & machine learning, Video & photo editing, 3D & design work, Study/work & everyday use). "Nothing
ranked yet … 349 machines and the scoring weights, above six use-case starting points" is correct.

**D1.** `yt_roast/tests/unit/ai-boundary.test.ts:170-175` walks every file under `src` and asserts
`not.toMatch(/NEXT_PUBLIC_|VITE_|PUBLIC_[A-Z]/)`; `app-boundary.test.ts:144-149` does the same over
the production files. `package.json` still has `"test": "vitest run"`. "A test fails if a
`NEXT_PUBLIC_` variable appears in the source" is literally true, and the softened wording dropped
the false "build" clause. Nothing stronger crept in (the regex is broader than the sentence, not
narrower).

## 2. Cover fixes

**Scrollbars — removed, nothing lost.** Column analysis on the new files: the right edge of
`roasttube.png` is uniform `#FAFAF9` for 19 columns with the `#C9C0AF` keyline last; `specwise.png`
is uniform cream with the page grid. Neither carries a track, thumb or arrow colour at any height
(checked at y = 5, 25 %, 50 %, 75 %, h−5), and 4× crops of both right edges show clean margin.
The generator (`assets/projects/normalize-covers.ps1:63,66`) crops 15px and 12px respectively, and
the sources confirm the removed strips are empty: `landing.png` 1280×800 with the last column 100 %
`#FCFCFC`; `specwise.png` 1440×1000 with the last column 100 % `#F3EFE4`. No interface was removed —
the RoastTube nav CTA and the SpecWise six tiles are complete in the output. Output sizes 1120×708 and
1120×784 match the script's arithmetic (crop 1265×800 and 1428×1000), so the pipeline reproduces the
committed assets.

**AI Code Mentor separation — fixed.** The frame is now `#C9C0AF` on all four edges over a
`#0D1117`/`#010409` body:

- `#C9C0AF` vs `#0d1117` = **10.49:1** (measured; `DESIGN.md:129-131` claims 10.5:1)
- `#C9C0AF` vs `#ffffff` = **1.80:1** — invisible as a keyline on white, which does not matter because
  the near-black body separates from white on its own.

In the dark render at 560px the cover is now clearly bounded; it no longer dissolves into the page.
`docs/DESIGN.md:127-135` has been updated to the same rule ("`#38342C` is not used"), and the asset
manifest now reads 1120×708 / 1120×784. The doc/asset drift I expected to find is not there.

**D2 is only half fixed.** The separation is solved; the emptiness is not. The capture is unchanged in
content (same dimensions, +13 bytes), and the mentor note that rescues the alt is **2.36:1** against
its panel (`#495863` on `#161B22`) — at the declared 560px its glyphs are roughly 3–4px tall, and
under 2px at 343px. It is in the pixels and therefore correct to describe, but it is not visible to a
sighted reader at either declared width, so the cover still reads as a mostly-empty black box. That is
a quality defect, not a truth defect: the alt no longer overclaims.

## 3. New defects introduced by the revision

**No new factual defect.** Every changed sentence was re-derived from source; none is contradicted,
none contradicts another line, and the mechanical structure did not regress. Three new *risks* were
introduced, none of them blocking:

1. **`README.md:64` now hard-codes a live number in the alt** ("349 machines"). When the catalog grows,
   the alt becomes false without anyone touching the image — a second place to remember, and one that
   no linter can see. The screenshot will age too, but the text is the part that reads as a claim.
2. **`README.md:28` now points at two elements whose labels contradict each other in the capture**: the
   output panel says "awaiting a run" while the mentor note says "Your code executed cleanly". The
   contradiction is the app's, not the README's, but the new alt makes it describable, and the page
   invites exactly this kind of reading. A re-capture with output on screen would remove it.
3. **`README.md:18` now opens the About on the degree** ("I am finishing a B.Tech in Data Science,
   and I build tools…") where it used to open on the work. The repetition it removed was real; the
   new order leads with the least interesting fact on the page. Editorial, not factual.

Carried over from the first pass and still open (docs only, no effect on the rendered page):
`docs/LAYOUT.md:29` still prescribes a `<div align="center">` hero that `docs/DESIGN.md:83` forbids,
`docs/DESIGN.md:31-32` still shows two `<source>` elements where the README uses one, and
`docs/DESIGN.md:79` still says separators are "three in total" against the README's seven. `CONTENT.md`
was correctly updated (RoastTube source URL, toolbox grouping).

## 4. Claim re-audit (changed prose)

| Line | Claim | Verdict | Source |
|---|---|---|---|
| 18 | "I am finishing a B.Tech in Data Science" | **verified** | `Portfolio/src/lib/data/personal.ts:11` |
| 18 | "tools where the hard part is the boundary" | **verified** (his own summary) | `personal.ts:10-11` |
| 20 | "how Chrome extensions fail closed when the camera dies" | **verified** | `Voicesheild/voice-shiled/README.md:27` ("fails the gate closed"), `:31` (media loss), `:157` (fail-closed design) |
| 40 | API never executes untrusted code; runner VM owns Docker | **verified** | `AI Mentor_/README.md:81-84,90-91` |
| 40 | host fallback strips secrets and is refused outside development | **verified in code** | `AI Mentor_/app_pkg/config.py:204-209` ("not permitted in Production"); `analyzer/core.py:215` ("refuses to boot") |
| 48 | "using only what the API returns" | **verified** — likes, subscriptions and playlists are the analysis input; the prose is Gemini's, disclosed at 58 | `yt_roast/README.md:5-8`; `src/lib/ai/prompt.ts:209-211`; `src/lib/analysis/config.ts:41,49` |
| 54 | 24-hour share links, capped 200, six scans / 10 min | **verified**, and the wording now matches the source | `yt_roast/README.md:78-79` |
| 66 | plain-English workload "becomes a ranked laptop list" | **verified** — deterministic ranking, DTO top 12; the quiz also asks budget and priorities, so "workload" is a simplification, not an error | `specwise/README.md:32-34,90` |
| 76 | browser never scores; frozen DTO rendered unchanged | **verified** | `specwise/README.md:32-34,76-78` |
| 92 | model choice "comes from measured memory and CPU" | **verified** against portfolio data (no Portable AI source on disk) | `Portfolio/…/projects.ts:41` |
| 92 | "so the same stick degrades sensibly on a slower machine" | **unverifiable offline** — an inference from "probe before choosing", no code to confirm the fallback behaviour | `projects.ts:41-43` |
| 100 | VoiceShield / UVD / Port Scanner one-liners | **verified** | `voice-shiled/README.md:4,235`; `yt_downloader/README.md:3,7-12`; `projects.ts:80` |
| 105 | "a Department of Data Science research prototype" (attached to the project) | **verified** — the department modifies the prototype, not him; ACE is never claimed | `voice-shiled/README.md:6` |
| 105 | "built with a collaborator" | **supported, not proven**: the repo lives under another account (`ahmed-ali-18/voice-shield`) and the reflog records `clone: from …/ahmed-ali-18/voice-shiled.git`; every local commit is authored by Pratik, and the project README never says it | `.git/config:9`; `.git/logs/HEAD`; `voice-shiled/README.md:6` |
| 117 | four languages are the working set | **verified** for the four named (`production` tier); "most of the code" is **unverifiable** (no LOC aggregate) | `tech-stack.ts:69-72` |
| 117 | Flask and pytest on the server; React/Next/Tailwind/Vite/HTML/CSS on the interface | **verified** | `AI Mentor_/README.md:87-88,120-133`; `tech-stack.ts:73-76,82` |
| 119 | PostgreSQL, SQLite, Prisma hold the data | **verified** | `AI Mentor_/README.md:89`; `specwise/README.md:54`; `package.json` prisma ^7.8.0 |
| 119 | "Docker, GitHub Actions, Vercel, Render and Git ship it" | **verified** — CI is real, not portfolio prose: `ci.yml` runs lint, pytest with a coverage gate, Playwright e2e and `npm run build`; `keepalive.yml` pings the Render health endpoint | `AI Mentor_/.github/workflows/ci.yml:71,108-112,154,199`; `keepalive.yml`; `AI Mentor_/README.md:140` |
| 119 | "currently exploring C, Three.js, Framer Motion, Figma and Postman" | **verified** — all five are `tier: "exploring"` | `tech-stack.ts:68,78,79,105,107` |

No contradiction found in the revised prose. The two soft spots are both "unverifiable offline" rather
than wrong: the Portable AI fallback behaviour and the "most of the code" aggregate.

## 5. Editorial

The four cards are still one skeleton — pitch, problem, three bullets, stack, one engineering
sentence, two links — and that is by design. What changed is the *phrasing*: dropping "cites the
evidence under every claim" and "instead of trusted" removes the "X instead of Y" tic that made the
middle of the page feel machine-assembled. Each card now opens on a different kind of claim
(capability / provenance / transformation / portability), so the sections are distinguishable by
subject even though the shape is identical. Verdict: still a template, but no longer a template with
the same sentence four times. That is the honest improvement.

New prose that sounds generated: only one sentence — "so the same stick degrades sensibly on a slower
machine". "Degrades sensibly" is the kind of phrase that survives a rewrite because it sounds
reasonable; an engineer would say "falls back to a smaller model". Everything else reads plain. The
About now opening on the degree (see §3) is the other editorial cost of the revision.

`README.md:125` (Current Focus) is excluded from judgement by instruction. It also changed under me —
a 141-line version at 20:46, then a new paragraph at 20:48 (hash `2799085C…`) — so I make no claim
about its wording in either direction. Every other line was re-read against the final file, and the
mechanical checks in §6 were re-run on it: still 141 lines, 1/7/4 headings, seven rules, zero
non-ASCII.

## 6. Mechanical re-run (regression)

| Check | Result |
|---|---|
| `# ` / `## ` / `### ` | 1 / 7 / 4 — unchanged, no level skipped |
| `---` rules | 7, at 14, 22, 96, 113, 121, 129, 137; blank line above and below every one, no setext |
| `<img>` / `alt=` | 4 / 4, one empty (hero, decorative) |
| `<picture>` / `<source>` | 1 / 1, `media="(prefers-color-scheme: dark)"` |
| `<table` `<svg` `<script` `<style` `<iframe` `<div` `<br` `align=` `shields.io` `![` | 0 each |
| non-ASCII bytes | 0 |
| backticks / code spans | 2 / 1, balanced |
| banned marketing words (seamless, cutting-edge, passionate, leverage, empower …) | 0 |
| broken image paths | 0 — all four `src` resolve |
| mobile overflow | 0 elements past the 343px column; covers render 343×152 / 343×217 / 343×240 |
| desktop overflow | none (`scrollWidth` 985 ≤ 1000 viewport) |

## 7. Final verdict

**PASS.** The three blockers and D1 are genuinely closed: every alt now describes the pixels, the
boundary-test sentence is literally true, the scrollbars are gone without losing interface, and the
dark cover separates at 10.49:1. The revised prose survives independent re-derivation from the
project files.

**Most damaging remaining issue:** the AI Code Mentor cover still earns its 560px poorly — 80 % of it
is empty editor and panel surface, the note that makes the new alt true is 2.36:1 against its panel
and roughly 3px tall at the declared width, and in dark mode the body is the page colour. It is now
*described honestly* but it does not yet *show the tool*. Re-capture with output and a hint on screen;
that is the one change that would move this page from correct to convincing. Not a publishing
blocker.

---

## Re-audit - reduced README (58 lines, uncommitted)

**Scope.** `README.md` as it stands in the working tree: 58 lines, 2,734 bytes, uncommitted (`git
status` shows only ` M README.md` plus untracked `docs/CONTENT-SLIM.md` and `docs/LAYOUT-SLIM.md`).
Baseline: `git show HEAD:README.md`, 141 lines, commit `e388126`. No repo file was edited and no
asset was touched. The render harness, screenshots and a throwaway HTTP server live under
`C:\Users\Pratik\AppData\Local\Temp\opencode\gokupy-qa`. I did not read the implementer's two
design notes; this verdict comes from the file and the renders.

**Method.** Converted the README to GitHub-flavoured HTML (headings, `---` as `<hr>`, standalone
images as their own paragraph, external and `mailto:` links, alt text preserved) and wrapped it in
a `.markdown-body` column: max-width 880px, 24px padding above 768px, 16px below - the same
approximation used in the previous audit. Rendered in Playwright's Chromium 158
(`Chrome/158.0.0.0`) at exactly 1280x900 and 375x812, light and dark, and captured full-page
screenshots. The dark page uses `data-theme` and swaps the `<picture>` fallback to `hero-dark.png`,
because a local file cannot make the `<source media="(prefers-color-scheme: dark)">` choose itself.

### 1. Render (the main deliverable)

| view | viewport | column | content | page height | h-overflow | screenshot |
|---|---|---|---|---|---|---|
| 1280 light | 1280x900 | 880 | 832 | 2609 | none | `shot-1280-light.png` (1265x2609) |
| 1280 dark | 1280x900 | 880 | 832 | 2609 | none | `shot-1280-dark.png` (1265x2609) |
| 375 light | 375x812 | 375 | 328 | 2372 | none | `shot-375-light.png` (360x2372) |
| 375 dark | 375x812 | 375 | 328 | 2372 | none | `shot-375-dark.png` (360x2372) |

Mobile content measures 328, not 343, because headless desktop Chromium reserves a 15px classic
scrollbar (`innerWidth` 375, `documentElement.scrollWidth` 360). A real phone uses an overlay
scrollbar, so the real column is 343 - the mobile wrap below is therefore one line pessimistic,
never optimistic. Full-page captures are 1265/360 wide for the same reason.

**Does it read as spacious and intentional, or thin and half-deleted?**
Intentional. 2,609px of four image-led cards does not read as a file that lost half its text; it
reads as a project index. The one thin moment is the top: hero, H1, two sentences, a link row,
then straight into cards - there is no prose left anywhere except one sentence per project. It is
a catalogue, not an editorial. That is a legitimate choice, not an accident, but "minimal" here
means "less to read", not "more air".

**Do the three screenshots crowd each other?**
No. Measured rhythm inside a card is H3 -> image 16px, image -> sentence 16px, sentence -> links
16px; between cards it is links -> next H3 24px. Cards do not run together because each is anchored
by a 248-392px image. The weakness is that inside-card and between-card gaps differ by only 8px, so
grouping is carried by image mass rather than whitespace.

**The AI Code Mentor cover, now more exposed.**
It is the worst asset on the page and the cut exposes it. Measured from the file: 97.5% of pixels
are below luma 40, mean luma 20.6, and the centre pixel is `#0D1117` - byte-for-byte the GitHub
dark page colour. In light mode it is a 560x248 near-black rectangle with a thin frame and a note
about 3px tall; it reads as a capture that failed to load. In dark mode its body is the page, so
only the frame and that 3px note survive - it looks like a hole between the heading and the
sentence. With the old bullets and stack line gone there is nothing around it to explain it. It
dominates in light and disappears in dark.

**The Technologies paragraph at 880 and at 375.**
352 characters, one paragraph. At 832px it is 4 lines / 96px; at 328px it is 8 lines / 192px. Not
a wall - it wraps cleanly and reads as one compact block. On mobile it is the densest text on the
page, but that is a low bar when everything else is one line.

**The image-less Portable AI card.**
Yes, it looks like a mistake. Three cards establish a strict image -> sentence -> links pattern,
then the fourth is heading, sentence, link. It sits directly after the tallest screenshot (560x392),
so the eye expects another image and gets a text stub. Nothing signals that the omission is
deliberate. On mobile the effect is stronger: three big screenshots, then a small paragraph.

**Vertical rhythm without `---`.**
Enough, because the images do the separating. The one junction that suffers is SpecWise -> Portable
AI, where a missing `---` and a missing image coincide: the only place the page reads under-spaced.

### 2. Structure

Outline, from the file:

```
# Pratik Behera
## Featured Projects
### AI Code Mentor
### RoastTube
### SpecWise
### Portable AI
## Technologies
## Contact
```

| element | expected | actual |
|---|---|---|
| H1 | 1 | 1 (line 6) |
| H2 | 3 | 3 (16, 50, 56) |
| H3 | 4 | 4 (18, 26, 34, 42) |
| H4+ | 0 | 0 |
| `---` | 3 | 3 (14, 48, 54) |
| images | 4 | 4 (hero 3, covers 20/28/36) |
| empty alt | 1 | 1 (hero, line 3) |

No heading level is skipped.

### 3. Assets

Every `src`/`srcset` resolves on disk (verified by opening each file, not by trusting the path).

| source | natural | bytes | rendered at 832 | rendered at 328 |
|---|---|---|---|---|
| `assets/hero/hero-light.png` | 1600x520 | 13,931 | 800x260 | 328x107 |
| `assets/hero/hero-dark.png` | 1600x520 | 14,468 | 800x260 | 328x107 |
| `assets/projects/ai-code-mentor.png` | 1120x496 | 41,094 | 560x248 | 328x145 |
| `assets/projects/roasttube.png` | 1120x708 | 158,693 | 560x354 | 328x207 |
| `assets/projects/specwise.png` | 1120x784 | 218,596 | 560x392 | 328x230 |

Declared widths are 800 (hero) and 560 (covers); everything fits inside 832 with no upscaling and
no horizontal overflow at either width.

**Alt text byte-identical to HEAD?** Yes, all four, by ordinal string comparison: hero `""` (both),
AI Code Mentor 143 chars, RoastTube 111, SpecWise 148. No drift. The three covers' alts were
verified against the pixels in the previous round, so they still describe the current images. (An
earlier manual pass suggested a SpecWise drift; the byte comparison disproves it - the strings are
identical.)

### 4. Link audit

| | URL | status |
|---|---|---|
| removed | `https://github.com/Goku-py/Port-Scanner-GUI` | expected - Project Scanner GUI was cut |
| added | none | - |

Everything else is the same URL set: portfolio site, LinkedIn, X, GitHub profile, three demo URLs,
three source repos, `mailto:`. Only labels moved: the hero row is now Portfolio / LinkedIn / Email /
X, GitHub moved to Contact, and "AI Code Mentor live demo" became "Live demo" under its heading.
No new destination, no dead-looking new link.

**Email.** Exactly `propratik087@gmail.com`, at all three occurrences: line 12 `mailto:`, line 58
link text and line 58 `mailto:`. A regex scan of the whole file returns only that string - no
`gmial`, `gmail.co` without the `m`, `pratik087@`, `propratik87@`, trailing dot or stray space. The
header's visible text is the word "Email", which is a label, not a typo. The address is unchanged
from HEAD and has no local file evidence (`personal.ts` defaults `email` to `""` and reads it from
the environment), so it is verified as consistent with the previous version, not as independently
correct.

### 5. Claim audit - shorter must not become false

| project | sentence | evidence | verdict |
|---|---|---|---|
| AI Code Mentor | coding practice for Python, Java, C and C++ that runs your code in a sandbox and hints instead of answering | `AI Mentor_\README.md` 15 ("Runs your code in Python, Java, C, or C++"), 28 ("Docker sandbox on a dedicated runner; host fallback is dev-only"), 11 ("hint ... does not hand you the answer") | accurate |
| RoastTube | roasts your own YouTube library and cites the evidence under every claim | `yt_roast\README.md` 5-7 is near-verbatim: "your own YouTube library ... cites the evidence behind every claim. Nothing is invented; viewing history and time spent are never ..." | accurate; does not claim viewing history and does not overstate the API (read-only OAuth over liked/saved/subscribed). The cut did drop "using only what the API returns", the clause that pre-empted "how can it see my library?", so it is true but less defended. |
| SpecWise | matches your workload, described in plain English, to a laptop through a ranking you can audit | `specwise\README.md` 3, 32-34 (quiz profile, frozen server DTO, no client re-ranking, per-result explanation); `Portfolio\...\projects.ts` ("plain-English quiz answers ... 7-stage weighted filter") | accurate; "plain English" means plain-language quiz answers, not free text, and the sentence does not claim free text |
| Portable AI | an offline chatbot that runs from an 8 GB USB stick with no internet and picks its model from measured hardware | `projects.ts` ("any 8GB+ USB stick ... check-system picks the right model for the PC hardware ... zero internet"); HEAD README 82, 86, 92 | accurate; no live demo is implied - the card offers only "Source on GitHub" |

**One claim outside the cards.** Line 10 still ends "... and on-device mic control". The only thing
on the page that could support that - VoiceShield - was deleted, and `projects.ts` has no
VoiceShield entry. This is a dangling capability claim.

### 6. Lost content

| removed | HEAD | acceptable? |
|---|---|---|
| Port Scanner GUI and its repo URL | 100, 109 | yes - explicitly expected; it is the only removed URL |
| VoiceShield, its collaborator credit, and "no frame, sample or metric leaves the machine" | 100, 105 | **regression** - not because a side project was cut, but because line 10 still promises "on-device mic control". It also removes the page's only "built with a collaborator" attribution. |
| Universal Video Downloader | 100, 107 | yes - one of three "also built" one-liners; consistent with a four-project page |
| NEXTRIX status ("static checks pass; the generator still warns; one gate fails without admin; nothing applied to real hardware") | 125 | acceptable, with a note: the page now contains no work-in-progress caveat and every card reads as shipped. Nothing false is claimed (NEXTRIX is not mentioned), but the old page's distinguishing honesty is gone. |
| RoastTube launch sequence (Upstash, env vars, domain, OAuth verification) | 127 | acceptable - there is a live demo and the page makes no launch claim |
| About: boundary thesis, "refuses to claim", C/memory, Chrome extensions | 16-20 | acceptable for a minimal page; the B.Tech survives in line 8 and C survives in the Technologies "currently exploring" list |
| How I Work (three principles) | 131-135 | acceptable - principles stated without evidence were the weakest section |
| per-project problem, bullets, "Built with ...", rationale | 32-40, 50-58, 68-76, 84-92 | the main real loss: those "Built with ..." lines were the only technology-to-project mapping, and the bullets held the specific evidence (24-hour share links, six-region pricing, the `NEXT_PUBLIC_` test). A fair trade for a visual index, but the page now shows that projects exist, not why they are careful. |
| Toolbox split into two paragraphs | 117-119 | no - both paragraphs merged into line 52 with every technology retained (352 chars); section renamed Technologies |

Retained: hero `<picture>`, B.Tech, Hyderabad, portfolio site, email, X, LinkedIn, GitHub, all four
one-line project descriptions, demo/source links, the full technology list, and the "currently
exploring" caveat. The B.Tech is present in line 8; no claim of in-progress work survives except
that education line and "currently exploring".

### 7. Accessibility

- PASS: one H1; H2s then H3s, no skipped level; all three content images have meaningful alt
  (111-148 chars); the email link's visible text is the address; no meaning is carried only by an
  image - every project has a sentence next to its capture.
- Decorative hero `alt=""` is defensible for an abstract banner, but if the banner encodes a
  figure, it needs a description.
- Minor, inherited not introduced: three links named "Live demo" and three named "Source on
  GitHub". In context each follows its heading (WCAG 2.4.4 allows context), but a screen reader's
  link list shows six indistinguishable names and the old page had the same labels.

### 8. Verdict

**PARTIAL.** The four-section design passes: structure is exactly 1/3/4/3/4/1, all assets resolve,
nothing overflows, all four renders hold together, every short description is still true against
its project file, and the only URL change is the expected Port Scanner removal. It does not read as
half-deleted; it reads as a deliberate project index.

It is not a clean PASS because the reduction introduced one content defect and left two spots that
look unfinished:

1. line 10 promises "on-device mic control" and the project that supported it is gone;
2. the AI Code Mentor cover is 97.5% below luma 40 and its body is exactly the dark page colour,
   so the first thing a dark-mode visitor sees is a hole;
3. the image-less Portable AI card reads as a missing screenshot.

**Single worst thing:** the second sentence promises four "complete tools", and the fourth -
on-device mic control - has nothing on the page behind it. A page that used to say it refuses to
claim what it cannot show now overclaims in its own tagline.

**Next action (owner: implementer).** One line fixes the worst defect: drop "and on-device mic
control" from line 10, or restore a one-line VoiceShield entry with its collaborator credit and a
repo link. Then give Portable AI a real capture or demote it to a one-line "Also built" note, and
re-shoot the AI Code Mentor cover with output and a readable hint on screen. None of this is a
publishing blocker; (1) is the only item I would treat as required before publishing.

---

## Follow-up - AI Code Mentor cover rebuilt on a paper plate

**Status: FIXED WITH CAVEAT.**

**Measured independently** (`System.Drawing`, no network, no installs, no edits):

| property | value |
|---|---|
| dimensions | 1120x541 |
| bytes | 38,482 |
| sha1 | E77AEF329FB1 |
| outer frame | `#C9C0AF`, 1px on all four edges |
| mat | `#F1ECE2`, 39px on all four sides |
| screenshot inside | 1040x461, background `#0D1117`, centred |
| mat vs `#ffffff` | 1.18:1 |
| mat vs `#0d1117` | 16.07:1 |
| frame vs `#ffffff` | 1.80:1 |
| frame vs `#0d1117` | 10.49:1 |
| screenshot vs `#ffffff` | 18.92:1 |
| screenshot vs `#0d1117` | 1.00:1 |

**Does the first project still read as a missing image in dark mode?** No. Rendered at the declared
`width="560"` (560x271) on `#0d1117`, the plate separates at 16.07:1 and the frame at 10.49:1; it
reads as a mounted screenshot, not a hole. At 343x166 the mat is 12px and still visible (the 1px
frame falls to 0.3px and effectively disappears). The plate looks deliberate rather than pasted:
the margin is even on all sides, the capture is centred, and the warm paper echoes the hero.

**Light mode, honestly.** On `#ffffff` the mat is 1.18:1 - below the 3:1 non-text threshold and
inert; the frame at 1.80:1 is a hairline that mostly vanishes at 343px. It does not look wrong,
because a dark app screenshot on white is normal and self-evident, but the plate provides no
structure in light: it is ~20px of near-white dead space around a 520px dark block. It reads as a
plain dark screenshot with a faint warm halo - acceptable, not deliberate.

**Pixels: same content, not the same pixels.** The capture was resampled from 1120x496 to 1040x461
(0.929x uniform, aspect held: 2.256 vs 2.258). A 20x20 block-mean comparison against the HEAD
version resampled to the same size agrees within 1-4 RGB levels, and the note's brightest pixel is
luma 86 in both (`#495863` -> `#50575C`), so framing and content are unchanged. Consequence: at 560
the screenshot now renders 520x230, 7% smaller than before, so the note the alt cites is about
2.6px tall (was 2.8px) at roughly 2.4:1 - still unreadable. The alt still describes the composition
(three lines, an output panel awaiting a run, one mentor note) accurately; it describes a detail a
sighted viewer cannot read.

**Other covers unchanged.** `roasttube.png` 1120x708 / 158,693 B (sha1 59E2AB4E4DA2),
`specwise.png` 1120x784 / 218,596 B (sha1 4E0CB8803171) - both match the previous audit, and
`git status` shows only `ai-code-mentor.png` modified among the assets.

**README is not untouched.** It is still 58 lines with 1 H1 / 3 H2 / 4 H3 / 3 rules / 4 images / 1
empty alt, but it is 2,752 bytes (was 2,734) and line 10 was rewritten: "and on-device mic control"
became "and YouTube roasts that cite their evidence". The +18-byte delta equals the +18-character
sentence swap, which accounts for the whole change - no other line moved. That edit closes the
dangling mic claim from the previous audit and makes the four-item tagline map 1:1 to the four
cards. It is a fix, but it is a content change, not an asset-only change.

**Page checks at 343px.** 343px content, no overflowing element, cover 343x166 inside the column,
file loaded (`complete`, natural 1120x541), no broken path; desktop column 832, cover 560x271, no
overflow.

**Verdict: FIXED WITH CAVEAT.** The reported dark-mode defect is genuinely fixed - the first
project no longer looks like it has no screenshot. Caveats: the plate does nothing on white; the
capture lost 7% to the resize, so its smallest detail is slightly less legible; and README line 10
changed even though the change set was described as asset-only.

**Single remaining thing I would change about that one image:** re-capture it with the run output
and the hint visible at a size that survives 560px. The mat makes an empty editor look intentional;
it does not make it informative.
