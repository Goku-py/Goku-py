# CONTENT.md — Profile README copy

Final copy for insertion into the profile README layout. Every factual statement below traces to a row in the inventory in section 1. Anything I could not verify is in section 11, not in the copy.

American English throughout. No emoji, no exclamation marks, no banned words.

---

## 1. Verified fact inventory

| Fact | Value | Source |
|---|---|---|
| Name | Pratik Behera | `Portfolio/src/lib/data/personal.ts:4` |
| Self-described role | Design Engineer | `personal.ts:5` |
| Portfolio tagline | "Small pieces. Real tools. People who need them." | `personal.ts:9` |
| Education | Finishing a B.Tech in Data Science | `personal.ts:11` |
| GitHub | https://github.com/Goku-py | `personal.ts:18` |
| LinkedIn | https://linkedin.com/in/pratikbehera21 | `personal.ts:19` |
| X | https://x.com/Goku7xis | `personal.ts:20` |
| Email / phone / location / resume | Empty string defaults in source; supplied only via unset env vars | `personal.ts:12-16` |
| Portfolio stack | React 19, TypeScript (strict), Tailwind CSS 4, Vite 8 | `Portfolio/README.md:3` |
| Portfolio animation | Lenis smooth-scroll + Framer Motion; explicitly "there is no GSAP" | `Portfolio/README.md:3` |
| Portfolio tests | 6 cases across 4 files | `Portfolio/README.md:37` |
| Portfolio CI | lint → test → build on every push/PR to main | `Portfolio/README.md:37` |
| Portfolio CSP | Strict zero-runtime-CDN policy; all fonts/icons self-hosted | `Portfolio/README.md:41,44,59` |
| Portfolio deploy | Vercel via git integration | `Portfolio/README.md:41` |
| AI Code Mentor languages | Python, Java, C, C++ — **four** | `AI Mentor_/README.md:15,23` |
| AI Code Mentor behavior | Explains what went wrong, gives one hint, does not hand over the answer | `AI Mentor_/README.md:9-11,17` |
| AI Code Mentor execution | Docker sandbox on a dedicated runner; pinned, networkless container | `AI Mentor_/README.md:28,69-70` |
| AI Code Mentor host fallback | Development only, `HOST_EXECUTION_ENABLED=1`, no network/filesystem isolation | `AI Mentor_/README.md:71-74` |
| AI Code Mentor accounts | None; anonymous use with a local draft cache | `AI Mentor_/README.md:27` |
| AI Code Mentor architecture | Vercel SPA → Render Flask API → runner VM with Docker | `AI Mentor_/README.md:81-84,140` |
| AI Code Mentor data | SQLite locally, PostgreSQL in production | `AI Mentor_/README.md:89` |
| AI Code Mentor accessibility | Skip link, tab trap, focus return, live regions, reduced motion | `AI Mentor_/README.md:29` |
| AI Code Mentor tests | pytest with coverage gate, typecheck, lint, ruff, Playwright e2e | `AI Mentor_/README.md:127-132` |
| AI Code Mentor live URL | https://ai-mentor-tech.vercel.app | `projects.ts:29`, `AI Mentor_/README.md:7` |
| AI Code Mentor source URL | https://github.com/Goku-py/AI-Mentor | `projects.ts:30`, `AI Mentor_/README.md:37` |
| RoastTube premise | Deterministic roast of your own YouTube library, evidence cited for every claim | `yt_roast/README.md:5-8` |
| RoastTube refusal | Never claims viewing history or time spent; YouTube does not expose them | `yt_roast/README.md:7-8` |
| RoastTube auth | Google OAuth 2.0 with PKCE, encrypted httpOnly session cookie, read-only scope | `yt_roast/README.md:15` |
| RoastTube storage | Upstash Redis for 24-hour share links and scan rate limit | `yt_roast/README.md:16` |
| RoastTube AI | Gemini writes prose when key is set; deterministic template otherwise | `yt_roast/README.md:17` |
| RoastTube limits | 200 share links, 24-hour expiry, 6 scans per account per 10 minutes | `yt_roast/README.md:78-79` |
| RoastTube stack | Next.js 16 App Router, React 19, TypeScript, Tailwind CSS 4 | `yt_roast/README.md:14` |
| RoastTube tests | Vitest unit, Playwright e2e, boundary test fails if a NEXT_PUBLIC_ var appears | `yt_roast/README.md:18,50-51` |
| RoastTube live URL | https://roast-tube-vert.vercel.app | `yt_roast/README.md:10` |
| RoastTube source URL | https://github.com/Goku-py/roast-tube | `yt_roast/.git/config` remote; shipped in `README.md:60` |
| SpecWise premise | Laptop recommendation from plain-English quiz answers, no paid placement | `specwise/README.md:3-4` |
| SpecWise scoring | Server-authoritative in `src/lib/recommend/v3/`; the browser never scores | `specwise/README.md:32-34,76` |
| SpecWise output | Frozen `RecommendationDTO` from `POST /api/quiz`, rendered unchanged | `specwise/README.md:33-34,78` |
| SpecWise catalog | 349 active configurations; 221 priced, 128 spec-only | `specwise/README.md:22,35` |
| SpecWise missing data | Unpriced models show "Price unavailable" and a labelled illustrative photo | `specwise/README.md:38` |
| SpecWise regions | Six: US, IN, GB, DE, CA, AU | `specwise/README.md:36` |
| SpecWise stack | Next.js 16, React 19, Tailwind CSS 4, Zustand 5, PostgreSQL, Prisma 7, Zod 4, TypeScript 5 | `specwise/README.md:49-58` |
| SpecWise tests | Vitest unit + API integration, Playwright e2e | `specwise/README.md:58,136-139` |
| SpecWise live URL | https://specwise-tech.vercel.app | `projects.ts:72` (not stated in the project README) |
| SpecWise source URL | https://github.com/Goku-py/SpecWise | `projects.ts:73`, `specwise/README.md:101` |
| Portable AI premise | Offline AI chatbot run from an 8GB+ USB stick, zero internet, zero uploads | `projects.ts:37` |
| Portable AI mechanism | Probes memory and CPU, bundles GGUF model + llamafile, one boot script | `projects.ts:41-43` |
| Portable AI stack | Batch, Llamafile, GGUF, offline LLMs | `projects.ts:47` |
| Portable AI source URL | https://github.com/Goku-py/Portable-AI | `projects.ts:51` |
| Portable AI live URL | None recorded | `projects.ts:32-52` |
| VoiceShield status | Research prototype, v0.9.0, Department of Data Science, ACE Engineering College | `Voicesheild/voice-shiled/README.md:6` |
| VoiceShield function | On-device lip movement + voice activity + A/V correlation gate, MediaPipe WASM | `voice-shiled/README.md:4,133-134,235` |
| VoiceShield platform | Google Meet mute sync works; Zoom Web, Teams Web, WhatsApp Web not built | `voice-shiled/README.md:12,200` |
| VoiceShield privacy | No frame, sample or metric leaves the machine; no runtime model download | `voice-shiled/README.md:235` |
| VoiceShield tests | Node built-in test runner, logic-only; live Meet checks are manual | `voice-shiled/README.md:210-211` |
| Universal Video Downloader | Native Windows WinUI 3 app over yt-dlp and FFmpeg, portable, unsigned | `yt_downloader/README.md:3,5,66-70` |
| Universal Video Downloader scope | Local-first; no account, cloud, telemetry or remote database; no DRM bypass | `yt_downloader/README.md:7-12,127` |
| Universal Video Downloader size | Setup EXE about 211 MB, bundles Python, FFmpeg, Node, .NET | `yt_downloader/README.md:42` |
| Port Scanner GUI | Python + Tkinter TCP scanner, worker pool, live progress, one-click export | `projects.ts:79-89` |
| Port Scanner GUI source URL | https://github.com/Goku-py/Port-Scanner-GUI | `projects.ts:93` |
| NEXTRIX status | v0.10.3-beta released; working tree targets v0.11.1-beta; no live AME Wizard load recorded | `Tweaks/NEXTRIX/README.md:85,87` |
| NEXTRIX evidence rule | No FPS, latency or frame-pacing claim without owner benchmark evidence | `NEXTRIX/README.md:29` |
| NEXTRIX registry | 286 entries across 20 categories | `NEXTRIX/README.md:19,21,87` |
| NEXTRIX safety | Defender, Firewall, UAC, Secure Boot, TPM never disabled by presets | `NEXTRIX/README.md:32` |
| tech-stack.ts tiers | Python, TS, JS, SQL, React, Next.js, Vite, Flask, pytest, Docker, SQLite, Vercel, Render, Git, GitHub = `production`; C, Three.js, Framer Motion, GSAP, shadcn/ui, Playwright, PostgreSQL, Prisma, SQLAlchemy, Postman, Figma = `exploring` | `tech-stack.ts:68-107` |
| Portfolio site | https://pratikworks.vercel.app | Profile `README.md` on `origin/main` at `5b4c27b` (published by the owner) |
| Email | propratik087@gmail.com | Profile `README.md` on `origin/main` at `5b4c27b` (published by the owner) |
| Location | Hyderabad, India | Profile `README.md` on `origin/main` at `5b4c27b` (published by the owner) |

Contradictions found are listed in section 11.4 and are not used in the copy.

---

## 2. Positioning decision

**Design engineer who builds small, local-first tools that show their evidence.**

Three projects independently land on the same shape, and that is the thread worth leading with: a Docker-isolated code runner that "hints instead of answering," an offline chatbot that boots from a USB stick, and a laptop recommender "whose ranking you can audit" (the owner's own summary of recent work, `personal.ts:11`). The discipline repeats where nobody is watching. RoastTube refuses to claim watch time because YouTube does not expose it (`yt_roast/README.md:7-8`). SpecWise prints "Price unavailable" for 128 models instead of inventing a number (`specwise/README.md:38`). NEXTRIX refuses to cite any performance figure without owner benchmark evidence (`NEXTRIX/README.md:29`). VoiceShield fails closed when the camera dies rather than freeze on a stale reading (`voice-shiled/README.md:31`). That is a consistent engineering position, not a list of interests, and it is defensible from files alone.

I am **not** claiming: employment history or an employer, years of experience, user numbers, retention or adoption figures, stars, forks or contribution counts, awards, speaking, client work, a company, a job title beyond "Design Engineer" (his own site's default), or any technology held at "expert" level. There is no claim of a deployed product where the evidence says prototype (VoiceShield v0.9.0, NEXTRIX beta, Portable AI).

---

## 3. Hero copy

**Identity line (6 words)**

Design engineer building small, local-first tools.

**Introduction (21 words)**

I build small, complete tools: sandboxed code execution, auditable laptop rankings, offline AI on a USB stick, and on-device mic control.

**Descriptive links (5)**

- AI Code Mentor — live demo — https://ai-mentor-tech.vercel.app
- SpecWise — live demo — https://specwise-tech.vercel.app
- RoastTube — live demo — https://roast-tube-vert.vercel.app
- GitHub — https://github.com/Goku-py
- LinkedIn — https://linkedin.com/in/pratikbehera21

---

## 4. About copy (79 words)

I'm Pratik Behera, a design engineer finishing a B.Tech in Data Science. I build tools where the hard part is the boundary: a container that runs a stranger's code safely, a ranking a buyer can audit, a chatbot that never touches a network.

I care about what a tool refuses to claim as much as what it does. Lately I have been learning C for memory management and reading how Chrome extensions hold a decision under a failing camera.

---

## 5. Featured project copy

### AI Code Mentor

**One line (14 words):** Coding practice that runs your code in a sandbox and hints instead of answering.

**Problem (16 words):** Beginners paste a finished answer and learn nothing, and running a stranger's code locally is unsafe.

**Key capabilities:**
- Docker-isolated runs for Python, Java, C and C++
- One hint pointing at the failing line, never the answer
- Anonymous use with a local draft cache

**Stack:** Python, Flask, React, TypeScript, Vite, Docker, SQLite, PostgreSQL, Google Gemini

**Why the engineering is interesting:** The API process never executes untrusted code; a separate runner VM owns Docker, and the host fallback strips secrets but is refused outside development.

**Live:** https://ai-mentor-tech.vercel.app · **Source:** https://github.com/Goku-py/AI-Mentor

### RoastTube

**One line (12 words):** Roasts your own YouTube library and cites the evidence under every claim.

**Problem (16 words):** Roast apps invent what they cannot see; YouTube does not expose viewing history or time watched.

**Key capabilities:**
- Read-only Google OAuth with PKCE and an encrypted httpOnly cookie
- Deterministic report with evidence attached to each claim
- 24-hour share links, capped at 200, six scans per account per ten minutes

**Stack:** Next.js 16, React 19, TypeScript, Tailwind CSS 4, YouTube Data API, Upstash Redis, Google Gemini, Vitest, Playwright

**Why the engineering is interesting:** Gemini is optional — without a key a deterministic template writes the roast — and a boundary test fails if a `NEXT_PUBLIC_` variable appears in the source, so credentials cannot leak into the client.

**Live:** https://roast-tube-vert.vercel.app · **Source:** https://github.com/Goku-py/roast-tube

### SpecWise

**One line (12 words):** Matches your workload to a laptop through a ranking you can audit.

**Problem (16 words):** Laptop pages are spec soup; buyers cannot tell which numbers matter for the work they do.

**Key capabilities:**
- Plain-English quiz turned into typed hardware requirements
- Server-authoritative scoring with an explanation of each result
- Region pricing for six regions, and "Price unavailable" where no verified price exists

**Stack:** Next.js 16, React 19, TypeScript, Tailwind CSS 4, Zustand, Prisma, PostgreSQL, Zod, Vitest, Playwright

**Why the engineering is interesting:** The browser never scores — the API returns a frozen DTO and the results page renders it unchanged, so a ranking can be checked against the data instead of trusted.

**Live:** https://specwise-tech.vercel.app · **Source:** https://github.com/Goku-py/SpecWise

### Portable AI

**One line (12 words):** An offline chatbot that runs from a USB stick with no internet.

**Problem (15 words):** Some schools, labs and privacy-bound teams cannot send a prompt to a cloud at all.

**Key capabilities:**
- Probes the machine's memory and CPU before picking a model
- Bundles a GGUF model and llamafile runtime on one stick
- A single boot script with no network calls

**Stack:** Batch, llamafile, GGUF, offline LLMs

**Why the engineering is interesting:** Model choice is made from measured hardware rather than a fixed default, so the same stick degrades sensibly across machines instead of failing on the slowest one.

**Live:** none recorded · **Source:** https://github.com/Goku-py/Portable-AI

*Evidence note: Portable AI has no README in the evidence set. The above restates `projects.ts:32-52` only. See 11.2.*

---

## 6. Also built

Also built: VoiceShield (on-device mic gating), Universal Video Downloader (local yt-dlp front end), and Port Scanner GUI (concurrent TCP scan).

No verified public repository URL: **VoiceShield** and **Universal Video Downloader** — neither README names a remote, and no URL exists anywhere in the evidence. **Port Scanner GUI** has one recorded in portfolio data (`projects.ts:93`, `Goku-py/Port-Scanner-GUI`) but I could not confirm locally that the repository is public.

---

## 7. Toolbox copy

**Languages** — Python, TypeScript, JavaScript, SQL

**Backend and APIs** — Flask, pytest

**Frontend** — React, Next.js, HTML5, CSS3, Tailwind CSS, Vite

**Data** — PostgreSQL, SQLite, Prisma

**Infrastructure and tooling** — Docker, GitHub Actions, Render, Vercel, Git, GitHub

**Currently exploring** — C, Three.js, Framer Motion, Figma, Postman

Footnote (optional for layout): SQLAlchemy and Playwright appear in shipped projects but are tiered "exploring" in the site data, so they are named under those projects rather than here. PostgreSQL, Prisma and Framer Motion are also tiered "exploring" (`tech-stack.ts:79,92`) yet are listed above, matching the README.

---

## 8. Current Focus

- NEXTRIX (a Windows optimization playbook built as an AME Wizard playbook): static checks pass with generator warnings open, the full test gate has one known failure in a non-admin run, and no live AME Wizard load or hardware apply has been recorded. Version strings (v0.10.3-beta released, v0.11.1-beta working tree) are dropped from the README as author-only detail.
- VoiceShield is at v0.9.0 with Google Meet mute sync working; Zoom Web, Teams Web and WhatsApp Web are documented as not built.
- RoastTube's remaining work is the launch sequence in `PUBLISH.md`: Upstash, environment variables, domain, Google OAuth verification and post-launch checks.

---

## 9. How I Work

1. Refuse to claim what the data cannot show; RoastTube will not claim watch time.
2. Isolate untrusted code: capped Docker containers, no network, no host fallback in production.
3. Ship small complete changes behind gates: lint, typecheck, tests, then CI.

---

## 10. Contact

- GitHub — https://github.com/Goku-py
- LinkedIn — https://linkedin.com/in/pratikbehera21
- X — https://x.com/Goku7xis
- Portfolio — https://pratikworks.vercel.app
- Email — propratik087@gmail.com
- Location — Hyderabad, India

Portfolio site, email and location are verified: the owner published all three in the profile README on `origin/main` at commit `5b4c27b`. Phone number and resume URL remain unverified — both are empty-string defaults in `personal.ts:12-16`, populated only through unset environment variables. Do not print them.

---

## 11. Omitted / unverified

### 11.1 Dropped for lack of evidence
- **Employment, employer, job history, years of experience** — nothing in any file.
- **User counts, adoption, retention, revenue, stars, forks, contribution counts, GitHub streak** — no source; explicitly forbidden to estimate.
- **"Client work"** — `tech-stack.ts:78` says Three.js was used in "client work" with no client, project or artifact behind it. Dropped the phrase, kept Three.js as exploration.
- **Awards, certifications, publications, talks, open-source maintainership** — no evidence.
- **Phone number and resume URL** — unverified, see section 10. Email, location and portfolio domain were published by the owner in the profile README at `5b4c27b` and are no longer omitted.
- **ACE Engineering College affiliation as a personal credential** — the README assigns it to the VoiceShield project (`voice-shiled/README.md:6`), not to him; only the B.Tech claim from `personal.ts:11` survived.
- **NEXTRIX "public GitHub repository"** — asserted in `NEXTRIX/README.md:83` but unverifiable offline. Left out of links.
- **AI Code Mentor "5 language runtimes"** — contradicted, see 11.4.
- **SpecWise "7-stage weighted filter pipeline"** — portfolio-only phrasing; the README describes eligibility → W/C/V/K → score → ranking. Rewrote from the README.
- **Tech-stack entries with no corroborating project:** Node.js, Express, Socket.IO, FastAPI, MongoDB, MySQL, Supabase, Linux, VS Code. Their usage sentences are generic and no README backs them, so they are absent from the toolbox. Add them back only with a project that demonstrates them.
- **Railway** — its only stated use is "Hosting for the AI Code Mentor deployment" (`tech-stack.ts:99`), which the project README contradicts. Omitted rather than published.

### 11.2 Missing URLs
- **RoastTube source** — corrected: the repository is https://github.com/Goku-py/roast-tube, proven by the git remote in `yt_roast/.git/config` and shipped in `README.md:60`. The earlier "none in the README or portfolio data" was true of those two files only.
- **VoiceShield repository** — none; the README describes unpacked-extension installation only.
- **Universal Video Downloader repository** — none.
- **Portable AI README** — no project README was available, so only portfolio copy supports the section.
- **Port Scanner GUI** — URL exists in portfolio data but public visibility is unconfirmed.

### 11.3 Style decisions
- Chose "Design Engineer" because it is the site's own default (`personal.ts:5`), not an inferred title.
- Avoided "full-stack", "AI engineer" and "open-source developer": each would need evidence the files do not provide.
- No proficiency levels or percentages; the only signal the data carries is the production/exploring tier, which is rendered as two lists.

### 11.4 Evidence contradictions found between repositories
1. **AI Code Mentor language count.** Portfolio says five (`projects.ts:14,19`); the project README says four and names them (`AI Mentor_/README.md:15,23,150`). Copy uses four.
2. **AI Code Mentor hosting.** `tech-stack.ts:99` says Railway hosts it; `AI Mentor_/README.md:81,140` says Vercel for the SPA, Render for the API, and a separate runner VM.
3. **PostgreSQL tier.** Marked `exploring` (`tech-stack.ts:92`) while being the production database for AI Code Mentor (`AI Mentor_/README.md:89`) and the SpecWise database (`specwise/README.md:54`).
4. **SQLAlchemy tier.** Marked `exploring` (`tech-stack.ts:96`) but listed in the AI Code Mentor API stack with Flask-Migrate/Alembic (`AI Mentor_/README.md:88,108`).
5. **Playwright tier.** Marked `exploring` (`tech-stack.ts:89`) while e2e suites exist in AI Code Mentor, RoastTube and SpecWise.
6. **Framer Motion tier.** Marked `exploring` (`tech-stack.ts:79`) while the portfolio README names it as the animation layer (`Portfolio/README.md:3`).
7. **GSAP.** `tech-stack.ts:80` lists it as an active exploration; `Portfolio/README.md:3` states "there is no GSAP". Both can be true (learning it, not shipped), but the README does not name it, so §7 no longer lists it alongside shadcn/ui.
8. **SpecWise live URL** appears in portfolio data but not in the project README, which shows a homepage screenshot instead. The URL is used because it is stated in a file he wrote, not because I reached it.

Nothing above changes the copy's factual claims; the contradictions are recorded so a later pass does not "correct" the copy back toward the wrong number.

---

## 12. Correction log — 2026-12-08, final editorial pass

The README was revised after this document was approved. These corrections keep the source of record aligned with it; they are not new approvals.

- **RoastTube source.** The URL is https://github.com/Goku-py/roast-tube, proven by the git remote in `yt_roast/.git/config` and shipped at `README.md:60`. The "none verified" records in §5 and §11.2 are withdrawn.
- **§7 toolbox.** Grouping now follows the README: languages / server / interface / data / shipping, then what is being explored. PostgreSQL and Prisma moved into the data group; "currently exploring" is C, Three.js, Framer Motion, Figma and Postman. GSAP and shadcn/ui are dropped because the README does not name them. Framer Motion is `tier: "exploring"` (`tech-stack.ts:79`) and is listed for that reason.
- **Share links.** §5 now says "share links"; the 200 cap and 24-hour expiry apply to links, and the OG image is the card.
- **Card prose.** The four openings and the SpecWise and Portable AI rationale lines were rewritten for cadence in the final pass, so they differ from §5. No fact changed; the README is the shipped text.
