# NVCC Branding — Teaching Material Toolkit

NOVA-branded HTML/CSS toolkit for any NVCC course. Produces print-ready slide decks, assignment handouts, rubrics, quizzes, and module cover sheets that all share the same green-and-gold identity.

Originally built as a Claude Code skill so an AI assistant can author new artifacts on demand — but the templates and CSS are plain HTML/CSS and can be used by hand from any text editor.

![NOVA brand topbar](https://img.shields.io/badge/brand-NOVA%20green%20%26%20gold-14662f) ![License](https://img.shields.io/badge/license-MIT-blue) ![No deps](https://img.shields.io/badge/build-no%20deps-success)

---

## See it live

- 📖 **[NVCC Brand Book](https://rmichak.github.io/nvcc-branding/)** — interactive design-system reference (colors, type, components, slide & handout artboards) hosted on GitHub Pages.
- 📄 **[Sample artifacts showcase (PDF)](https://rmichak.github.io/nvcc-branding/nvcc-branding-showcase.pdf)** — 14-page combined PDF: cover sheet → assignment → rubric → quiz → 6-slide lecture deck. Each example is the same fictitious GEN 100 course rendered through the brand kit.

---

## What's in the box

```
nvcc-branding/
├── SKILL.md                      ← Claude Code skill spec (read this first)
├── references/
│   ├── brand-tokens.md           ← all colors, fonts, sizes, spacing
│   ├── component-patterns.md     ← concept boxes, bullets, code blocks, tables, badges
│   ├── slide-templates.html      ← copy-paste HTML for all 6 slide types
│   ├── handout-templates.html    ← copy-paste HTML for assignment, rubric, quiz, cover
│   ├── handout-styles.css        ← <style> block for any handout
│   └── assets/
│       ├── nvcc-slides.css       ← canonical slide stylesheet (drop into your project)
│       └── nova-logo.svg         ← clean NOVA logo
├── examples/                     ← demo source HTML
│   ├── sample-slides.html
│   ├── sample-assignment.html
│   ├── sample-rubric.html
│   ├── sample-quiz.html
│   ├── sample-cover-sheet.html
│   └── render-all.sh             ← bash script: HTML → PDF for every example
├── docs/                         ← GitHub Pages site
│   ├── index.html                ← interactive NVCC Brand Book
│   └── nvcc-branding-showcase.pdf← combined sample PDF (all five artifacts)
└── LICENSE                       ← MIT
```

## Brand identity at a glance

| Token            | Hex       | Where it shows up                                  |
| ---------------- | --------- | -------------------------------------------------- |
| NOVA Green       | `#14662f` | Headings, bullets, footer, primary fills           |
| NOVA Green Dark  | `#0f4d24` | Inline-code text, callout text                     |
| NOVA Green Light | `#e8f3ec` | Concept-box bg, "you-try-it" slide bg              |
| NOVA Gold        | `#cc9900` | Eyebrows, try-badges, the gradient sliver          |
| NOVA Gold Light  | `#fdf6e3` | Warning-callout bg                                 |
| Red (annotations)| `#c2282d` | Caveat-font handwritten annotations only           |

**Brand signature:** a hard 70/30 green→gold gradient on the topbar. Never blend it smoothly.

```css
background: linear-gradient(90deg,
  var(--nova-green) 0%,
  var(--nova-green) 70%,
  var(--nova-gold) 70%,
  var(--nova-gold) 100%);
```

**Fonts:**
- **Inter** — UI, body copy, headings
- **JetBrains Mono** — code (ligatures **off** — students must be able to type what they see)
- **Caveat** — red handwritten annotations only, max one per slide

---

## Quick start — by hand

For a one-off handout (assignment, rubric, quiz, cover sheet):

1. Copy `references/handout-templates.html` into your working directory.
2. Inline `references/handout-styles.css` into the `<style>` block.
3. Copy `references/assets/nova-logo.svg` next to your HTML (or into an `assets/` subfolder).
4. Add the Google Fonts link to your `<head>`:
   ```html
   <link rel="preconnect" href="https://fonts.googleapis.com">
   <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
   <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=JetBrains+Mono:wght@400;500&family=Caveat:wght@500;700&display=swap" rel="stylesheet">
   ```
5. Fill in `{{COURSE_CODE}}`, `{{COURSE_NAME}}`, `{{MODULE_NUMBER}}`, `{{MODULE_TITLE}}`.
6. Render to PDF with headless Chrome:
   ```bash
   "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
       --headless=new --disable-gpu --no-pdf-header-footer \
       --print-to-pdf=out.pdf "file://$(pwd)/yourdoc.html"
   ```

For a slide deck, pull `references/slide-templates.html` and `references/assets/nvcc-slides.css` instead.

## Quick start — as a Claude Code skill

If you use [Claude Code](https://claude.com/claude-code), drop this whole repo into your skills directory so the assistant can author branded artifacts for you on demand:

```bash
git clone https://github.com/rmichak/nvcc-branding.git \
    ~/.claude/skills/nvcc-teaching
```

Then in any Claude Code session, ask things like:

> Create a branded module cover for **CSC 200 — Module 04 — Inheritance**.

> Generate a printable rubric for the final project, 5 criteria × 4 levels, NVCC brand.

> Build a 12-slide lecture deck on subnetting using the NVCC brand kit.

The skill auto-activates on any phrase that mentions NVCC, NOVA, slides, handouts, rubrics, quizzes, or syllabi.

## Render the example artifacts

The `examples/` folder ships fully-filled-in HTML samples for a fictitious **GEN 100 — Generic Course** so you can see what each artifact type looks like without authoring anything.

```bash
cd examples
./render-all.sh        # produces a .pdf next to every .html
```

Each sample is intentionally meta — the slide deck demonstrates the brand by *teaching about itself*; the assignment, rubric, and quiz use the same fake course as their subject matter.

---

## Hard rules (don't break these)

- **Never** soften the 70/30 topbar gradient. The hard split is the signature.
- **Never** enable code-font ligatures. Always set `font-variant-ligatures: none` and `font-feature-settings: "liga" 0, "calt" 0, "clig" 0`.
- **Never** use red except for: Caveat annotations, the `--red` warning highlight in bullet lists, and negative-index labels.
- **Always** include the course-string footer on every slide and handout.
- **Always** use NOVA green for primary headings — never substitute Bootstrap blue, Tailwind sky, etc.
- **Always** keep paragraph copy in Inter; only use Caveat for the rotated red annotation pattern.

See [`SKILL.md`](SKILL.md) for the full design system reference.

---

## License

MIT — see [`LICENSE`](LICENSE). The NOVA wordmark in `nova-logo.svg` is the property of Northern Virginia Community College; this repo only uses it for material produced by NVCC faculty.
