# NVCC Brand Tokens — Framework-Agnostic Reference

CSS custom properties mirror the canonical `content/_template/slides.css` exactly. Drop this `:root` block into any project to get the full NOVA design system.

## CSS Variables

```css
:root {
  /* Brand */
  --nova-green:        #14662f;
  --nova-green-dark:   #0f4d24;
  --nova-green-light:  #e8f3ec;
  --nova-gold:         #cc9900;
  --nova-gold-light:   #fdf6e3;

  /* Neutrals */
  --ink:               #111827;
  --ink-muted:         #4b5563;
  --ink-faint:         #9ca3af;
  --line:              #e5e7eb;

  /* Code & alert */
  --code-bg:           #1e293b;
  --red:               #c2282d;
}
```

## Hex Quick Reference

| Token              | Hex       | Role                                                  |
| ------------------ | --------- | ----------------------------------------------------- |
| `--nova-green`      | `#14662f` | Primary. Headings, bullets, page numbers, footer mark |
| `--nova-green-dark` | `#0f4d24` | Inline-code text, callout text, h2 in handouts        |
| `--nova-green-light`| `#e8f3ec` | Concept-box bg, "you-try-it" slide bg, inline-code bg |
| `--nova-gold`       | `#cc9900` | Eyebrows, try-badges, gradient sliver, warning border |
| `--nova-gold-light` | `#fdf6e3` | Warning callout bg, brand-book annotation bg          |
| `--ink`             | `#111827` | Body text, slide title                                |
| `--ink-muted`       | `#4b5563` | Subtitles, doc subtitle, body in muted contexts       |
| `--ink-faint`       | `#9ca3af` | Footer text                                           |
| `--line`            | `#e5e7eb` | Borders, dividers, table cell borders                 |
| `--code-bg`         | `#1e293b` | Dark code-block background                            |
| `--red`             | `#c2282d` | Caveat annotations, warning hl in bullets             |

## Code Block Syntax Colors

Dark theme (default `.code-block`):
- keyword: `#c084fc`
- string: `#86efac`
- number: `#fbbf24`
- comment: `#64748b` italic
- variable: `#67e8f9`
- function: `#f472b6`
- operator: `#94a3b8`
- line-num: `#475569`
- text: `#e2e8f0`

Light theme (`.code-block.light`, bg `#f9fafb`):
- keyword: `#7c3aed`
- string: `#166534`
- number: `#b45309`
- comment: `#6b7280` italic
- function: `#be185d`

## Type Badge Pastels

| Class         | Background  | Text       |
| ------------- | ----------- | ---------- |
| `.type-int`   | `#fef3c7`   | `#92400e`  |
| `.type-float` | `#dbeafe`   | `#1e40af`  |
| `.type-str`   | `#dcfce7`   | `#166534`  |
| `.type-bool`  | `#fce7f3`   | `#9d174d`  |
| `.type-list`  | `#e0e7ff`   | `#3730a3`  |
| `.type-dict`  | `#fef9c3`   | `#854d0e`  |

## Status Colors (success concept-box)

- `.concept-box.success` bg: `#dcfce7`, border: `#15803d`, text: `#14532d`

## Spacing Scale (4px base)

| Pixels | Use                                        |
| ------ | ------------------------------------------ |
| 4      | bullet sub-item gap                        |
| 8      | inline gaps, badge padding-y               |
| 12     | bullet gap, callout padding                |
| 16     | body gap inside slide                      |
| 24     | section gap, doc-frame gap                 |
| 36     | two-col gap                                |
| 48     | slide horizontal padding                   |
| 56     | handout horizontal padding                 |

## Radii

| Pixels | Use                                |
| ------ | ---------------------------------- |
| 2      | topbar gradient                    |
| 3      | inline code, badge                 |
| 4      | meta-pill, h2.part-header          |
| 6      | concept box, code block, swatch    |
| 8      | (reserved for large feature cards) |

## Topbar Gradient

```css
linear-gradient(90deg,
  var(--nova-green) 0%,
  var(--nova-green) 70%,
  var(--nova-gold)  70%,
  var(--nova-gold)  100%);
```

| Surface  | Height |
| -------- | ------ |
| Slide    | 8px    |
| Handout  | 10px   |
| Brand-book demo | 12px |

## Page Sizes

- **Slide**: `@page { size: 254mm 142.9mm; margin: 0; }` → 16:9 PDF for WeasyPrint
- **Handout**: standard letter (8.5" × 11"), `.doc-frame { width: 820px; }` for screen preview

## Google Fonts Import

```css
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&family=JetBrains+Mono:wght@400;500&family=Caveat:wght@500;700&display=swap');
```

Or HTML link (preferred — preconnect speeds first paint):

```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&family=JetBrains+Mono:wght@400;500&family=Caveat:wght@500;700&display=swap" rel="stylesheet">
```

## Code Ligature Disable (mandatory on every code element)

```css
font-variant-ligatures: none;
font-feature-settings: "liga" 0, "calt" 0, "clig" 0;
```

Without this, `==`, `!=`, `=>`, `>=`, `->` render as glyphs students can't reproduce by typing.
