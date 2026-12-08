<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/hero/hero-dark.png">
  <img src="assets/hero/hero-light.png" alt="" width="800">
</picture>

# Pratik Behera

Design engineer building small, local-first tools.

I build complete tools: sandboxed code execution, auditable laptop rankings, offline AI on a USB stick, and on-device mic control.

[AI Code Mentor live demo](https://ai-mentor-tech.vercel.app) | [SpecWise live demo](https://specwise-tech.vercel.app) | [RoastTube live demo](https://roast-tube-vert.vercel.app) | [GitHub](https://github.com/Goku-py) | [LinkedIn](https://linkedin.com/in/pratikbehera21)

---

## About

I build tools where the hard part is the boundary: a container that runs a stranger's code safely, a ranking a buyer can audit, a chatbot that never touches a network. I am finishing a B.Tech in Data Science.

I care about what a tool refuses to claim as much as what it does. Lately I have been learning C for memory management and reading how Chrome extensions fail closed when the camera dies.

---

## Selected Work

### AI Code Mentor

<img src="assets/projects/ai-code-mentor.png" alt="AI Code Mentor: a Python editor with three lines, one prompting a deliberate mistake, above an output panel awaiting a run and one mentor note." width="560">

Coding practice that runs your code in a sandbox and hints instead of answering.

Beginners paste a finished answer and learn nothing, and running a stranger's code locally is unsafe.

- Docker-isolated runs for Python, Java, C and C++
- One hint pointing at the failing line, never the answer
- Anonymous use with a local draft cache

Built with Python, Flask, React, TypeScript, Vite, Docker, SQLite, PostgreSQL and Google Gemini.

The API process never executes untrusted code. A separate runner VM owns Docker; the host fallback strips secrets and is refused outside development.

[Live demo](https://ai-mentor-tech.vercel.app) and [Source on GitHub](https://github.com/Goku-py/AI-Mentor)

### RoastTube

<img src="assets/projects/roasttube.png" alt="RoastTube's landing page before a scan: a 'Roast my YouTube' button and a verdict card that shows no score yet." width="560">

Roasts your own YouTube library, using only what the API returns.

Roast apps invent what they cannot see; YouTube does not expose viewing history or time watched.

- Read-only Google OAuth with PKCE and an encrypted httpOnly cookie
- Deterministic report with evidence attached to each claim
- 24-hour share links, capped at 200, six scans per account per ten minutes

Built with Next.js 16, React 19, TypeScript, Tailwind CSS 4, YouTube Data API, Upstash Redis, Google Gemini, Vitest and Playwright.

Gemini is optional: without a key a deterministic template writes the roast, and a test fails if a `NEXT_PUBLIC_` variable appears in the source, so credentials cannot leak into the client.

[Live demo](https://roast-tube-vert.vercel.app) and [Source on GitHub](https://github.com/Goku-py/roast-tube)

### SpecWise

<img src="assets/projects/specwise.png" alt="SpecWise home page with nothing ranked yet: a catalog snapshot of a few hundred laptops and the scoring weights, above six use-case starting points." width="560">

Your workload, described in plain English, becomes a ranked laptop list.

Laptop pages are spec soup; buyers cannot tell which numbers matter for the work they do.

- Plain-English quiz turned into typed hardware requirements
- Server-authoritative scoring with an explanation of each result
- Region pricing for six regions, and "Price unavailable" where no verified price exists

Built with Next.js 16, React 19, TypeScript, Tailwind CSS 4, Zustand, Prisma, PostgreSQL, Zod, Vitest and Playwright.

The browser never scores: the API returns a frozen DTO and the results page renders it unchanged, so a ranking can be checked against the data.

[Live demo](https://specwise-tech.vercel.app) and [Source on GitHub](https://github.com/Goku-py/SpecWise)

### Portable AI

An offline chatbot that runs from an 8 GB USB stick with no internet.

Some schools, labs and privacy-bound teams cannot send a prompt to a cloud at all.

- Probes the machine's memory and CPU before picking a model
- Bundles a GGUF model and llamafile runtime on one stick
- A single boot script with no network calls

Built with Batch, llamafile, GGUF and offline LLMs.

Model choice comes from measured memory and CPU, so the same stick degrades sensibly on a slower machine.

[Source on GitHub](https://github.com/Goku-py/Portable-AI)

---

## Also Built

VoiceShield (on-device mic gating), Universal Video Downloader (local yt-dlp front end), and [Port Scanner GUI](https://github.com/Goku-py/Port-Scanner-GUI) (concurrent TCP scan).

<details>
<summary>One sentence on each</summary>

VoiceShield is a Department of Data Science research prototype, built with a collaborator. It gates the microphone from lip movement, voice activity and audio/video correlation, with the mute synced in Google Meet. No frame, sample or metric leaves the machine.

Universal Video Downloader is a native Windows app over yt-dlp and FFmpeg, local-first with no account, cloud or telemetry.

Port Scanner GUI is a Python and Tkinter TCP scanner with a worker pool, live progress and a one-click export.

</details>

---

## Toolbox

Most of the code is Python, TypeScript, JavaScript and SQL. Flask and pytest handle the server side; React, Next.js, Tailwind CSS, Vite, HTML5 and CSS3 handle the interface.

PostgreSQL, SQLite and Prisma hold the data, and Docker, GitHub Actions, Vercel, Render and Git ship it. I am currently exploring C, Three.js, Framer Motion, Figma and Postman.

---

## Current Focus

NEXTRIX is a Windows tuning playbook for AME Wizard that adapts to the hardware in front of it, lets you choose each change individually, records the exact state it found, and can undo any change on its own. Static checks pass; the generator still warns, one test gate fails without admin rights, and nothing has been applied to real hardware yet.

RoastTube's remaining work is its launch sequence: Upstash, environment variables, domain, Google OAuth verification and post-launch checks.

---

## How I Work

- Refuse to claim what the data cannot show; RoastTube will not claim watch time.
- Isolate untrusted code: capped Docker containers, no network, no host fallback in production.
- Ship small complete changes behind gates: lint, typecheck, tests, then CI.

---

## Contact

Questions are best sent on [LinkedIn](https://linkedin.com/in/pratikbehera21); I post what I am building on [X](https://x.com/Goku7xis). The code is on [GitHub](https://github.com/Goku-py), the site is [pratikworks.vercel.app](https://pratikworks.vercel.app), and email is [propratik087@gmail.com](mailto:propratik087@gmail.com). I am based in Hyderabad, India.
