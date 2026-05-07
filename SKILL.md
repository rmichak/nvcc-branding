---
name: nvcc-teaching
description: NVCC (Northern Virginia Community College) branding system for any teaching material across any NVCC course — slide decks, assignment handouts, rubrics, quizzes, syllabi, lab guides, and cover sheets. Course-agnostic — works for any course code (ITN, ITP, CSC, NET, etc.). Activates on "NVCC", "NOVA", "branded material for NVCC", "create slide deck", "create assignment", "module slides", "handout", "rubric", "syllabus", "lab guide", or any course-content authoring task tied to NVCC.
---

# NVCC Teaching Material Brand Skill

Apply Northern Virginia Community College (NOVA) branding consistently across **every** course you teach. Use this for any printable or screen artifact bound for the classroom — slide decks, assignment handouts, rubrics, quizzes, lab guides, syllabi, cover sheets, project briefs.

The brand is **course-agnostic** — only the course code, course name, and module info change between artifacts.

## Brand Identity

- **Institution**: Northern Virginia Community College (NOVA / NVCC)
- **Primary**: NOVA Green `#14662f`
- **Accent**: NOVA Gold `#cc9900`
- **Signature**: Hard 70/30 green-to-gold topbar gradient — never soften it
- **Typography**: Inter (UI/body), JetBrains Mono (code, ligatures off), Caveat (red handwritten annotations only)
- **Render target**: WeasyPrint, 16:9 PDF for slides; standard letter for handouts

## When to Use

Triggered when the user asks to create or update **any** teaching artifact for **any** NVCC course:

- Slide decks (lecture, lab, guest talk, review session)
- Assignment handouts and project briefs
- Rubrics (assignment, project, presentation)
- Quizzes and exams (in-class or take-home)
- Lab guides and walkthroughs
- Module cover sheets and weekly schedules
- Syllabi and course intro packets
- Any printable or PDF artifact destined for NOVA students or faculty

If the artifact carries the instructor's name as NOVA faculty, this skill applies — regardless of subject (Linux, Python, cyber, networking, web, math, etc.).

## Workflow

1. **Ask for course config** if not obvious from context:
   - `{{COURSE_CODE}}` — e.g. `ITP 270`, `ITN 170`, `CSC 200`
   - `{{COURSE_NAME}}` — e.g. `Programming for Cybersecurity`, `Linux Administration`
   - `{{MODULE_NUMBER}}` — e.g. `Module 05`
   - `{{MODULE_TITLE}}` — e.g. `Functions & Scope`
   - `{{TERM}}` — e.g. `Spring 2026` (optional)
2. **Pick template** — slide deck, assignment, rubric, quiz, cover sheet
3. **Pull base CSS** — copy `references/assets/nvcc-slides.css` into the project's `assets/` dir; for handouts, inline the doc-frame CSS from `references/handout-styles.css`
4. **Pull logo** — copy `references/assets/nova-logo.svg` into project assets
5. **Add Google Fonts** in `<head>`:
   ```html
   <link rel="preconnect" href="https://fonts.googleapis.com">
   <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
   <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&family=JetBrains+Mono:wght@400;500&family=Caveat:wght@500;700&display=swap" rel="stylesheet">
   ```
6. **Build content** using the templates in `references/slide-templates.html` and `references/handout-templates.html`
7. **Footer string** — every slide footer reads `{{COURSE_CODE}} — {{COURSE_NAME}} · NOVA`

## Design Tokens — Quick Reference

### Colors

| Token                  | Hex       | Usage                                      |
| ---------------------- | --------- | ------------------------------------------ |
| `--nova-green`         | `#14662f` | Primary brand, headings, bullets, footer   |
| `--nova-green-dark`    | `#0f4d24` | Inline-code text, callout text             |
| `--nova-green-light`   | `#e8f3ec` | Concept-box bg, "you-try-it" slide bg      |
| `--nova-gold`          | `#cc9900` | Eyebrows, try-badge, gradient sliver       |
| `--nova-gold-light`    | `#fdf6e3` | Warning-callout bg                         |
| `--ink`                | `#111827` | Body text                                  |
| `--ink-muted`          | `#4b5563` | Subtitles, muted labels                    |
| `--ink-faint`          | `#9ca3af` | Footer text                                |
| `--line`               | `#e5e7eb` | Dividers, borders                          |
| `--code-bg`            | `#1e293b` | Dark code block background                 |
| `--red`                | `#c2282d` | Caveat annotations, warning highlights     |

### Typography

| Role          | Family           | Weight | Size       | Notes                          |
| ------------- | ---------------- | ------ | ---------- | ------------------------------ |
| Display       | Inter            | 700    | 64px / 1.1 | Title-slide big-title          |
| Section title | Inter            | 700    | 70-100px   | UPPERCASE, letter-spacing 1px  |
| Slide title   | Inter            | 700    | 26-38px    | UPPERCASE, letter-spacing 0.5px |
| Eyebrow       | Inter            | 700    | 11-13px    | UPPERCASE, letter-spacing 2-3px, gold |
| Body          | Inter            | 400/600| 15-18px    | line-height 1.55                |
| Code          | JetBrains Mono   | 400    | 13-18px    | line-height 1.85, ligatures OFF |
| Annotation    | Caveat           | 700    | 19-28px    | red, rotate(-4deg)              |

**Critical:** JetBrains Mono ligatures must be disabled. Always set `font-variant-ligatures: none` and `font-feature-settings: "liga" 0, "calt" 0, "clig" 0;` on every code element.

### Topbar Gradient (brand signature)

```css
background: linear-gradient(90deg,
  var(--nova-green) 0%,
  var(--nova-green) 70%,
  var(--nova-gold) 70%,
  var(--nova-gold) 100%);
```

- 8px tall on slides
- 10px tall on handouts
- The hard 70/30 split is the brand signature. Never use a smooth blend.

### Spacing & Radii

- Base unit: 4px
- Slide outer padding: 22px top, 48px sides
- Handout outer padding: 36px 56px
- Body gap: 16px / Section gap: 24px / Two-col gap: 36px
- Radii: 3px (badges), 4px (meta-pills), 6px (concept boxes, code blocks), 8px (large cards)

## Slide System (1280×720, @page 254mm × 142.9mm)

Six slide types, in order of typical use:

1. **Title** — `.title-slide` — opens deck. Big NOVA logo, module label (gold eyebrow), 46px green title, muted sub.
2. **Section divider** — `.section-slide` — between major parts. Gold eyebrow, 70px UPPERCASE title with one word in `--nova-green` accent.
3. **Content (2-col)** — default. Code on left, bullets/concept-box on right.
4. **Content (full-width)** — `.slide-body.full-width` — for tables, long lists, or single-column flow.
5. **You Try It** — `.try-slide` — green-tinted background, gold try-badge, hands-on prompt.
6. **Big Idea** — `.big-idea` — centered, 42px green statement with gold eyebrow.

Every slide carries: `.slide-topbar` → `.slide-header` (title + subtitle) → `.slide-body` → `.slide-footer` (course string + page number in green).

## Handout System

Five handout types:

1. **Assignment** — full multi-page HTML with topbar, course-line eyebrow, doc-title, meta-pill (points + due), body sections (Purpose / What you'll build / Steps / Submit / Rubric).
2. **Module cover sheet** — single page, large title, learning objectives, week-at-a-glance.
3. **Standalone rubric** — table-only, points column right-aligned in mono.
4. **Quiz print** — numbered questions with answer-line spacing.
5. **Lecture handout** — slides → 4-up print with notes margin.

All handouts use `.doc-frame` (820px wide, white bg) with the standard topbar and shared header/footer chrome. See `references/handout-templates.html`.

## Components

### Concept boxes
```html
<div class="concept-box">          <!-- green, default info -->
<div class="concept-box warning">  <!-- gold, caution -->
<div class="concept-box success">  <!-- emerald, confirmation -->
```

### Bullet list (Ana Bell style)
- `.bullet-list` — green square bullet `▪`, nested level uses gold square
- `.bullet-list .hl` — red bold for highlighted phrases
- `.bullet-list strong` — ink-colored emphasis

### Code blocks
- `.code-block` — dark `#1e293b` bg, syntax classes: `.keyword .string .number .comment .variable .func .operator`
- `.code-block.light` — light variant for differentiated examples
- Always wrap each line in a `<div>` and use `&nbsp;` for indentation (preserves `white-space: pre-wrap`)

### Tables
- `.slide-table` — green header row with white uppercase 11px text, alternating `#f9fafb` row bg
- Handout rubric: `table.rubric` with `td.points` (mono, green, right-aligned, 70px wide)

### Annotations (handwritten red)
```html
<div class="annotation" style="top: 120px; right: 60px;">
  Errors are your friends. Really!
</div>
```
Caveat font, red, `rotate(-4deg)`. Use sparingly — one per slide max.

### Type badges (when teaching data types)
`.type-int .type-float .type-str .type-bool .type-list .type-dict` — pill-shaped pastel backgrounds.

## Module File Topology

Standard structure for a course module:

```
content/
  _template/
    slides.css              ← shared NOVA stylesheet (copy from references/)
    nova-logo.svg           ← shared logo
  module-NN-{slug}/
    slides.html             ← lecture deck
    assignment.html         ← weekly handout
    rubric.html             ← (optional) standalone rubric
    quiz.html               ← (optional) quiz
    solutions/              ← instructor-only
      assignment-solution.html
      NOTES.md
```

## Hard Rules

- **Never** soften the 70/30 topbar gradient. It is the brand signature.
- **Never** enable code ligatures. Always set `font-feature-settings: "liga" 0, "calt" 0, "clig" 0`.
- **Never** use red except for: Caveat annotations, the `--red` warning highlight in bullet lists, and negative-index labels in `.index-grid.neg`.
- **Always** include the course-string footer on every slide and handout footer.
- **Always** use NOVA green for primary headings and accents — never substitute Bootstrap blue, Tailwind sky, etc.
- **Always** keep paragraph copy in Inter; only use Caveat for the rotated red annotation pattern.

## Reference Files

- **`references/brand-tokens.md`** — full token table + CSS variables
- **`references/slide-templates.html`** — copy-paste slide HTML for all 6 slide types
- **`references/handout-templates.html`** — copy-paste assignment, rubric, quiz, cover sheet
- **`references/handout-styles.css`** — `.doc-frame` CSS to inline into handouts
- **`references/component-patterns.md`** — concept boxes, bullets, code blocks, tables, badges
- **`references/assets/nvcc-slides.css`** — the canonical slide stylesheet (drop into `_template/`)
- **`references/assets/nova-logo.svg`** — sanitized NOVA logo (use directly in `<img>`)
