# NVCC Component Patterns

Reusable building blocks used across slides and handouts. Pair each with the canonical CSS in `references/assets/nvcc-slides.css` (slides) or `references/handout-styles.css` (handouts).

## Concept Boxes

Three flavors. Pick by intent — never mix two on the same slide.

```html
<!-- Default: green, informational. Use for "Why this matters" or definitions. -->
<div class="concept-box">
  <strong>Why functions?</strong> Same scan, called against 1024 ports — written once.
</div>

<!-- Warning: gold, caution. Use for pitfalls, ethical reminders, gotchas. -->
<div class="concept-box warning">
  <strong>Don't scan hosts you don't own.</strong> Use scanme.nmap.org for testing.
</div>

<!-- Success: emerald, confirmation. Use after a worked example to reinforce. -->
<div class="concept-box success">
  <strong>Nice.</strong> Your function is now reusable across every later module.
</div>
```

In handouts, the equivalents are `.doc-callout` and `.doc-callout.warning` (no success variant — keep handout tone neutral).

## Bullet List (Ana Bell style)

Square bullets in NOVA green. Nested bullets switch to gold.

```html
<ul class="bullet-list">
  <li><strong><code>def</code></strong> introduces a function</li>
  <li>Parameters are <span class="hl">named inputs</span></li>
  <li>Indentation is the body
    <ul>
      <li>4 spaces, never tabs</li>
      <li>Mixing causes <code>IndentationError</code></li>
    </ul>
  </li>
  <li><strong><code>return</code></strong> sends a value back to the caller</li>
</ul>
```

- `.hl` — red bold, for the one phrase per bullet that students must internalize
- `<strong>` — ink-colored emphasis (default body color)
- `<code>` — green inline code

**Rule of three:** never put more than 5 top-level bullets on one slide. If you need more, split into two slides.

## Code Blocks

### Dark theme (default)

```html
<div class="code-block">
  <div><span class="comment"># scan_helpers.py</span></div>
  <div><span class="keyword">def</span> <span class="func">is_open</span>(<span class="variable">host</span>, <span class="variable">port</span>):</div>
  <div>&nbsp;&nbsp;&nbsp;&nbsp;<span class="keyword">return</span> <span class="number">True</span></div>
</div>
```

Each line is wrapped in a `<div>`. Indentation uses `&nbsp;` (4 per level) — `white-space: pre-wrap` then preserves it. **Never** put raw Python newlines inside; the renderer needs explicit `<div>`s.

Syntax classes:

| Class       | Use for                                  |
| ----------- | ---------------------------------------- |
| `.keyword`  | `def`, `return`, `if`, `for`, `class`    |
| `.func`     | function name in a definition or call    |
| `.variable` | parameters, locals, instance variables   |
| `.string`   | string literals including f-strings      |
| `.number`   | numeric literals, booleans               |
| `.comment`  | `# comments` (rendered italic, dim)      |
| `.operator` | `+`, `-`, `==`, etc. when emphasized     |
| `.line-num` | line numbers (rare; use sparingly)       |

### Light theme

`<div class="code-block light">…</div>` — light background, darker syntax colors. Use to differentiate input vs. output, "before" vs. "after", or instructor sample vs. student template.

### Handout pre-block

In handouts, use `<pre class="code">` (preserves real whitespace, no per-line `<div>`s):

```html
<pre class="code">def is_open(host, port):
    try:
        socket.create_connection((host, port), 2)
        return True
    except OSError:
        return False</pre>
```

## Tables

### Slide table

```html
<table class="slide-table">
  <thead>
    <tr><th>Mistake</th><th>Symptom</th><th>Fix</th></tr>
  </thead>
  <tbody>
    <tr><td>Forgot to call it</td><td>Nothing prints</td><td>Add <code>scan(host, port)</code></td></tr>
  </tbody>
</table>
```

Green header row, alternating zebra (`#f9fafb` on even rows). Keep to 3-4 columns max for slide legibility.

### Handout rubric table

```html
<table class="rubric">
  <thead>
    <tr><th>Criterion</th><th>Points</th></tr>
  </thead>
  <tbody>
    <tr><td>Function defined correctly</td><td class="points">10</td></tr>
    <tr><td><strong>Total</strong></td><td class="points"><strong>25</strong></td></tr>
  </tbody>
</table>
```

`.points` cell is JetBrains Mono, NOVA green, right-aligned, 70px wide.

## Try Badge & You-Try-It Slide

The full-slide "You Try It" pattern uses `class="slide try-slide"`. For an inline badge anywhere else:

```html
<div class="try-badge">You Try It</div>
```

Gold pill, white uppercase text. Sparingly — once per section divider at most.

## Meta Pill (handouts)

Right side of handout headers. Holds points + due date.

```html
<div class="meta-pill">25 pts · Due Sun 11:59 PM</div>
```

Green-on-light-green, bordered. Always single-line — use `·` (middle dot) as separator.

## Type Badges

For data-types lessons:

```html
<span class="type-badge type-int">int</span>
<span class="type-badge type-float">float</span>
<span class="type-badge type-str">str</span>
<span class="type-badge type-bool">bool</span>
<span class="type-badge type-list">list</span>
<span class="type-badge type-dict">dict</span>
```

Pastel pills in JetBrains Mono. Inline-block, so they flow with text.

## Caveat Annotation (red handwritten)

The brand's most distinctive callout. Use for "the thing students always trip on" — never for plain decoration.

```html
<div class="annotation" style="top: 120px; right: 60px;">
  Errors are your friends. Really!
</div>
```

- Caveat font, red, `rotate(-4deg)`, max-width 240px
- Position absolutely inside a `.slide-body` (the parent has `position: relative` via `.col-left/.col-right`)
- **Max one per slide.** Two competes for attention.
- Phrasing: short, conversational, encouraging. Like a TA wrote it on the whiteboard.

## Index Grid (string indexing visual)

For Module 3 / string-indexing lessons:

```html
<table class="index-grid">
  <tr class="idx"><td>0</td><td>1</td><td>2</td><td>3</td><td>4</td></tr>
  <tr><td>H</td><td>e</td><td>l</td><td>l</td><td>o</td></tr>
  <tr class="neg"><td>-5</td><td>-4</td><td>-3</td><td>-2</td><td>-1</td></tr>
</table>
```

Three rows: positive index (green, top), characters (boxed, center), negative index (red, bottom). One of the few places `--red` is used for non-warning content — it visualizes the negative-indexing gotcha.

## Slide Footer (every slide)

```html
<div class="slide-footer">
  <span>{{COURSE_CODE}} — {{COURSE_NAME}} · NOVA</span>
  <span class="page-num">11</span>
</div>
```

Page number always in NOVA green. Course string left-aligned, page number right-aligned. **Always include this** — the absent footer is the easiest way to spot an off-brand slide.

## Handout Footer

```html
<div class="footer">
  <div>{{COURSE_CODE}} — {{COURSE_NAME}} · NOVA</div>
  <div class="brand-mark">
    <img src="assets/nova-logo.svg" alt="NOVA" />
  </div>
</div>
```

NOVA logo right-aligned, course string left. 18px logo height.
