# AGENTS.md — Lern

Minimalist interactive learning platform built with **Rust/WASM**, live client-side **Typst-WASM**, and vanilla **ES Modules** (offline-first, zero external CDNs).

For deeper architecture notes, see [INSTRUCTIONS.md](INSTRUCTIONS.md).

---

## Adding Course Material (Reproducible Playbook)

### 1. Course Metadata (`content/<category>/<course_slug>/course.json`)

```json
{
    "description": "Concise, subject-focused summary of topics covered."
}
```

Optional fields:
- `"kind"`: `"static"` (default), `"flexible"` (dynamic library such as Biology), or `"python"` (interactive coding challenges + theory).
- `"submodules"`: declare sub-modes declaratively instead of hardcoding in JS:
  ```json
  "submodules": [
      { "id": "lab_exam", "label": "Lab Exam Prep", "button_id": "mode-lab-exam" }
  ]
  ```

### 2. Static Question Files (6 files per question)

Pick a globally unique `<id>` (e.g., `ssp_exam_01`, `qm_42`, `ca_107`) and create:

1. `questions/<id>.json`
2. `questions/<id>.typ`
3. `explanations/<id>.typ`
4. `formulae/<id>.typ`
5. `solution_steps/<id>.typ`
6. `prerequisites/<id>.typ`

#### Template: `questions/<id>.json`
```json
{
    "correct_index": 0,
    "num_alternatives": 4,
    "has_explanation": true,
    "has_formulae": true,
    "has_solution_steps": true,
    "has_prerequisites": true,
    "label": "exam",
    "topics": ["Topic A", "Topic B"],
    "references": [
        {
            "book": "Standard Textbook Title (Edition)",
            "chapter": "3.4",
            "topic": "Specific Topic Name"
        }
    ],
    "difficulty": "medium"
}
```
- Valid `label`: `"practice"` or `"exam"`.
- Valid `difficulty`: `"easy"`, `"medium"`, or `"hard"`.
- Optional `"submodule"`: matches an `id` declared in `course.json`.
- Vary `correct_index` (note: Rust WASM deterministically shuffles alternatives by question ID).

#### Template: `questions/<id>.typ`
```typst
#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Question prompt here (no numbering).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Alternative 0

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Alternative 1

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Alternative 2

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Alternative 3

#expl_page(include "../explanations/<id>.typ")
#formulae_page(include "../formulae/<id>.typ")
#steps_page(include "../solution_steps/<id>.typ")
#prereq_page(include "../prerequisites/<id>.typ")
```

#### Supplementary pages
- `explanations/<id>.typ`: starts with `#import "/content/template.typ": *`, page/text setup, `Explanation:\n\n`, then the **complete derivation and final answer**.
- `formulae/<id>.typ`: key equations and definitions only.
- `solution_steps/<id>.typ`: method/strategy walkthrough **WITHOUT revealing the final numerical or algebraic answer** (students can open this tab before grading).
- `prerequisites/<id>.typ`: required background concepts.

---

## Content & Typst Rules

- **No course codes or university-specific names** anywhere in `content/` (no `1TM013`, `1MA022`, `TD103`, `Uppsala`, `SLU`, lab manual names, etc.). Cite standard textbooks only and keep `course.json` descriptions concise and subject-focused.
- **Self-contained prompts**: include any needed physical constants, lattice parameters, mobilities, or tabulated values directly in the prompt.
- **No question numbering** in prompts (never start with `1.`, `Question 1`, `Problem A.1`, etc.).
- **Verify math in Python first**: before writing calculation questions, verify every numeric answer with a Python script run via `uv run` (e.g., `uv run script.py`).
- **Native Typst only (no LaTeXisms)**:
  - Use `planck` (NOT `planck.reduce` — unsupported in Typst 0.15 / WASM).
  - Use `plus.minus`, `arrow.r`, `integral_a^b`, `chevron.l`, `chevron.r`, `approx`, `times`, `dot`, `degree`, `dif`, `partial`.
  - Add spaces between multiplied variables (`$2 x y$`, `$h k l$`) and quote multi-letter words in math (`$u."key"$`, `$E_("F")$`).
  - Shared macros (`list_style`, `CO`, `CH`, `CaCO`, `HCO`, `N_2O`, `H_2CO`, `H_2O`) live in **`content/preamble.typ`** (single source of truth). Do not duplicate them in JS or tests.
- **Inline vector diagrams**: build figures using only built-in Typst primitives (`#align(center, box(width: ..., height: ..., { place(...) line(...) circle(...) rect(...) }))`) with inline `#text(size: ...)[...]`. Do not use external packages, external images, or `#set text(...)` / `#set page(...)` inside diagrams.

---

## Architecture & Generated Files

```text
content/preamble.typ                  ──► dist/js/typst-preamble.js (auto-generated)
content/<cat>/<course>/               ──► generate_questions.py
                                            ├── dist/manifest.json (lazy-load index)
                                            ├── dist/courses/<cat>/<course>.json
                                            └── dist/questions.json (for tests)
src/{lib.rs, quiz.rs}                 ──► dist/pkg/ (via wasm-pack)
crates/python_runner/src/lib.rs       ──► dist/pkg_python/ (via wasm-pack)
dist/{index.html, css/app.css, js/*}  ──► frontend ES modules (no build bundler)
```

Key frontend modules:
- `dist/js/html.js`: `escapeHtml()` — use for every dynamic or user-controlled `innerHTML` interpolation.
- `dist/js/course-meta.js`: data-driven helpers for `kind` and `submodules`.
- `dist/js/state.js`: localStorage + IndexedDB persistence, `State.loadAsync()`, lazy `State.loadCourseData()`.
- `dist/js/navigation.js`: hash routing (`#menu`, `#category/...`, `#course/...`, `#quiz/...`).
- `dist/js/render.js` + `dist/js/render-results.js`: question rendering, study tabs, grading summary, and review view.
- `dist/js/typst-renderer.js`: live Typst-WASM rendering with LRU + IndexedDB SVG caching.
- `dist/js/math-evaluator.js`: complex/symbolic evaluator with strict finite checks and relative tolerance.
- `dist/js/python-ide.js` + `dist/js/python-worker.js`: RustPython WASM runner with 8s timeout & worker termination/respawn.

---

## Build & Verification Commands

Run the matching gate after every change:

- **Content changes (`content/`)**:
  ```bash
  uv run generate_questions.py && npm run test:all && uv run -m unittest tests/test_typst_wasm_coverage.py
  ```
- **Rust quiz core changes (`src/`)**:
  ```bash
  ./build.sh && npm run test:all
  ```
- **Python runner changes (`crates/python_runner/`)**:
  ```bash
  cargo test --manifest-path crates/python_runner/Cargo.toml && wasm-pack build crates/python_runner --target web --out-dir ../../dist/pkg_python && rm -f dist/pkg_python/.gitignore
  ```
- **Python script linting**:
  ```bash
  uvx ruff check generate_questions.py tests/test_typst_wasm_coverage.py
  ```
- **Local dev server**: `uv run serve.py` (serves `dist/` on `http://localhost:8001` with COOP/COEP headers).

`npm run test:all` runs `cargo test` plus all 9 Node suites including `test_question_integrity.js` (manifest & course JSON sync), `test_html_escaping.js`, and `test_typst_wasm_exhaustive.js` (compiles **every** question, alternative, explanation, study tab, and Biology snippet in real Typst-WASM).

---

## Code Rules

- **Offline-first**: never introduce external CDN `<link>`, `<script>`, or `import` URLs. Keep fonts and assets local.
- **No `confirm()` / `alert()`**: use `attachTwoStepConfirm()` from `dist/js/ui.js` for destructive actions.
- **No `target/` in git**: `.gitignore` ignores `target/` recursively; keep `dist/js/typst_ts_*.wasm` and `dist/pkg_python/python_runner_bg.wasm` checked in (no `node_modules/` required to build/run).
- **WASM state**: `src/lib.rs` uses `thread_local! { RefCell<Option<Quiz>> }` — never reintroduce `Mutex` + `.lock().unwrap()`.
- **Python tooling**: always use `uv` (`uv run file.py`, `uvx ruff`).
