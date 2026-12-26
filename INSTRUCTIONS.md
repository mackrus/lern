# Lern - Project Instructions

An interactive math, physics, programming, and biology learning webapp.
Think brilliant.com but more minimal, built with Rust + WebAssembly + client-side Typst-WASM.

> **Quick Agent Playbook**: See [AGENTS.md](AGENTS.md) for the step-by-step guide to adding course material, Typst/content rules, and verification commands.

## Tech Stack & Tools

- **Core Logic**: Rust (`src/lib.rs`, `src/quiz.rs`) using `thread_local! { RefCell<Option<Quiz>> }`, compiled to WebAssembly via `wasm-pack` (`dist/pkg/`).
- **Python Execution Engine**: RustPython (`crates/python_runner/src/lib.rs`) compiled to WASM (`dist/pkg_python/`) and executed inside a Web Worker (`dist/js/python-worker.js`) with single-pass placeholder substitution and an 8s wall-clock timeout/terminate recovery.
- **Content Engine**: Live client-side Typst-WASM (`@myriaddreamin/typst.ts` in `dist/js/typst-renderer.js`) using the shared preamble generated from `content/preamble.typ` (`dist/js/typst-preamble.js`), bundled local fonts (`dist/assets/fonts/`), and a two-tier SVG cache (in-memory LRU + IndexedDB).
- **Automation & Tooling**: Python (via `uv` for script execution and `ruff` for linting) and Node.js (`npm run test:all` for JS integration + exhaustive Typst-WASM tests).
- **Frontend**: Offline-first Vanilla ES Modules & CSS (`dist/index.html`, `dist/css/app.css`, `dist/css/themes.css`, `dist/js/`), featuring zero external CDN dependencies, hash routing (`#menu`, `#category/...`, `#course/...`, `#quiz/...`), a zero-dependency complex math evaluator (`dist/js/math-evaluator.js`), HTML escaping (`dist/js/html.js`), and dynamic biology quiz generator (`dist/js/biology.js`).

## Technical Principles

1. **No Slop**: Write code that is crisp, performant, and easy to understand.
2. **Native Typst Notation**: Content MUST be written in native Typst code from the start. Do not use LaTeX-style syntax or backslashes for Greek letters/symbols. Use standard Typst symbols (e.g., `planck`, `chevron.l`, `psi`). Shared macro definitions live solely in `content/preamble.typ`.
3. **Runtime Typst-WASM Compilation & Lazy Loading**: `generate_questions.py` extracts raw Typst source (`question_raw`, `content_raw`, `explanation_raw`, `prerequisites_raw`, `formulae_raw`, `solution_steps_raw`) while respecting comments, strings, and brace depth when stripping top-level boilerplate or splitting `#pagebreak()`. It emits:
   - `dist/manifest.json` (lightweight startup index)
   - `dist/courses/<category>/<course>.json` (lazy-loaded on demand via `State.loadCourseData()`)
   - `dist/questions.json` (unified archive used by test suites)
   - `dist/js/typst-preamble.js` (generated from `content/preamble.typ`)
4. **UI, Security & Grading Focus**:
   - Standard multiple-choice alternatives are hidden by default to encourage independent problem-solving, and are deterministically shuffled by question ID in Rust WASM (`src/quiz.rs`).
   - Numerical questions (where ≥ 2 alternatives evaluate to valid finite numbers/complex expressions via `math-evaluator.js`) automatically render an interactive expression input with live evaluation. `Complex.equals()` enforces finite checks and relative tolerance with a `1e-12` zero floor.
   - Free-text input questions (e.g., Biology plant identification) grade via Rust WASM (`evaluate_text_answer_wasm`) using normalized Levenshtein similarity (1.0p exact, 0.5p for ≥ 0.7 ratio) with HTML-escaped character-level visual diffs.
   - All dynamic/user-controlled `innerHTML` interpolations must pass through `escapeHtml()` from `dist/js/html.js`.
   - Destructive UI actions use inline two-click confirmation (`attachTwoStepConfirm()` in `dist/js/ui.js`) instead of native `confirm()`.
   - Navigation (Next/Previous) wraps around indefinitely, and browser Back/Forward works via hash routing.
   - Grading is a manual action triggered by the user; cumulative stats update even on immediate grade and parse safely with `try/catch`.
   - Theme defaults to OS `prefers-color-scheme: light` on first visit when no saved `theme` key exists.
5. **Solution Steps vs Explanations**:
   - **`solution_steps/`**: Guides the student through the problem-solving strategy, method, and key milestones **without** giving away the final numerical or algebraic answer. Available in the Study Guide before grading.
   - **`explanations/`**: Revealed only after grading; contains the complete step-by-step mathematical derivation and final answer.
6. **No Course Codes or University References**:
   - Keep `content/` free of university names, course codes (`1TM013`, `1MA022`, `TD103`, etc.), and internal lab manual citations. Keep `course.json` descriptions concise and subject-focused, and make question prompts self-contained with all required constants.

## Development Workflow

- **Linting**: Use `uvx ruff check generate_questions.py tests/test_typst_wasm_coverage.py` (or `uvx ruff format .`).
- **Testing**:
  - Rust & JS + exhaustive Typst-WASM suite: `npm run test:all` (runs `cargo test` + 9 Node suites including `test_question_integrity.js`, `test_html_escaping.js`, and `test_typst_wasm_exhaustive.js`).
  - Python Typst coverage check: `uv run -m unittest tests/test_typst_wasm_coverage.py` (set `FULL_VALIDATE=1` to compile every snippet via the `typst` CLI).
  - Python runner crate tests: `cargo test --manifest-path crates/python_runner/Cargo.toml`.
- **Building**:
  - Content only: `uv run generate_questions.py`
  - Core WASM + content: `./build.sh`
  - Python runner WASM: `wasm-pack build crates/python_runner --target web --out-dir ../../dist/pkg_python && rm -f dist/pkg_python/.gitignore`
- **Serving**: Use `uv run serve.py` (or `./restart.sh`) to serve `dist/` at `http://localhost:8001` with COOP/COEP headers and caching disabled.

---

## Agent Architecture & Codebase Map

### High-Level Architecture Flow

```text
content/preamble.typ              # Single source of truth for Typst macros
content/<Category>/<course_dir>/
  ├── course.json                 # {"description": "...", "kind"?: "...", "submodules"?: [...]}
  ├── questions/library.json      # (Flexible courses only, e.g. Biology) Dynamic item library
  ├── questions/<id>.typ          # Question prompt + Alternatives (separated by #pagebreak())
  ├── questions/<id>.json         # Metadata (correct_index, difficulty, label, topics, references, submodule?)
  ├── explanations/<id>.typ       # Detailed post-grading derivation & final answer
  ├── formulae/<id>.typ           # Formulae & key theorems study tab
  ├── solution_steps/<id>.typ     # Strategy walkthrough study tab (no final answer)
  └── prerequisites/<id>.typ      # Required background knowledge study tab
            │
            ▼ (uv run generate_questions.py)
dist/manifest.json                # Lightweight startup index (3 KB)
dist/courses/<cat>/<course>.json  # Lazy-loaded per-course payloads
dist/questions.json               # Aggregated DB for tests
dist/js/typst-preamble.js         # Generated JS export of content/preamble.typ
            │
            ▼ (Browser Runtime — 100% Offline-First)
┌──────────────────────────────────────────────────────────────────────────┐
│ Rust WASM (`src/lib.rs`, `src/quiz.rs` -> `dist/pkg/`)                   │
│   • `thread_local! RefCell` quiz state, deterministic shuffle, scoring   │
│ Python WASM Worker (`crates/python_runner/` -> `dist/pkg_python/`)       │
│   • RustPython VM with single-pass placeholder substitution & 8s timeout │
│ Vanilla JS Frontend (`dist/js/`, `dist/css/app.css`)                     │
│   • `typst-renderer.js`: Live Typst-WASM -> SVG with local fonts & LRU   │
│   • `course-meta.js`: Data-driven `kind` / `submodules` helpers          │
│   • `html.js`: `escapeHtml()` XSS sanitization helper                    │
│   • `db.js` & `state.js`: IndexedDB fallback (`loadAsync`), lazy loader  │
│   • `math-evaluator.js`: Finite-safe complex/symbolic expression matcher │
│   • `render.js` & `render-results.js`: Quiz, study tabs, grading, review │
│   • `navigation.js`: Hash routing & two-step confirm resets              │
│   • `physics.js`, `biology.js`, `python-ide.js`, `ui.js`, `theme.js`     │
└──────────────────────────────────────────────────────────────────────────┘
```

### Current Content Modules

- **`content/mathematics/`**: `complex_analysis`, `multivariable_calculus` (`type: "static"`)
- **`content/physics/`**: `climate`, `quantum_mechanics`, `solid_state_physics` (with `lab_exam` submodule declared in `course.json`), `thermodynamics` (`type: "static"`)
- **`content/programming/`**: `python` (`kind: "python"`)
- **`content/biology/`**: `växtkännedom_(svenska)` (`kind: "flexible"`, driven by `questions/library.json` and `dist/js/biology.js`)

### Module Structure Specification (Static Courses)

When adding or updating a static course module under `content/<Category>/<course_dir>/`:

1. **`course.json`**:
   ```json
   {
       "description": "Short subject-focused summary of topics covered."
   }
   ```
   Optional `"kind"` (`"static" | "flexible" | "python"`) and `"submodules"` (`[{ "id": "...", "label": "...", "button_id": "..." }]`).

2. **`questions/<id>.typ`**:
   - Imports `/content/template.typ` (or `../../../template.typ`).
   - Uses `#set page(width: q_width, height: auto, margin: q_margin)` and `#set text(size: q_size)`.
   - Each alternative is placed on a new page via `#pagebreak()`, `#set page(width: a_width, margin: a_margin)`, `#set text(size: a_size)`.
   - Includes helper pages at bottom:
     ```typst
     #expl_page(include "../explanations/<id>.typ")
     #formulae_page(include "../formulae/<id>.typ")
     #steps_page(include "../solution_steps/<id>.typ")
     #prereq_page(include "../prerequisites/<id>.typ")
     ```

3. **`questions/<id>.json`**:
   ```json
   {
       "correct_index": 0,
       "num_alternatives": 4,
       "has_explanation": true,
       "has_formulae": true,
       "has_solution_steps": true,
       "has_prerequisites": true,
       "label": "practice",
       "topics": ["Topic A", "Topic B"],
       "references": [
           {
               "book": "Standard Textbook Title (Edition)",
               "chapter": "Chapter/Section number (e.g., 4.5)",
               "topic": "Specific Topic Name"
           }
       ],
       "difficulty": "medium"
   }
   ```

4. **Supplementary Typst Pages** (`explanations/`, `formulae/`, `solution_steps/`, `prerequisites/`):
   - Import `/content/template.typ`: `*` and set `i_width`/`i_margin`/`i_size`.
   - **Crucial Rule for `solution_steps/`**: outline the algorithmic/conceptual steps only; keep the final computed answer exclusively in `explanations/`.

### Typst Syntax Best Practices in Lern

- **No LaTeXisms**:
  - Use `planck` (never `planck.reduce` or `\hbar`).
  - Use `plus.minus` (never `\pm` or `pm`).
  - Use `integral_a^b` (never `int_a^b` or `\int`).
  - Use spaces between multiplied variables in math mode: `$2 x y$` or `$x y$` (never `$2xy$` or `$xy$`).
  - String subscripts and multi-letter attributes require quotes: `$N_("zeros")$`, `$u."key"$`.
  - Use `arrow.r` (never `\rightarrow`).
  - Use `chevron.l` and `chevron.r` for angle brackets `⟨ ⟩`.
  - Use `CC`, `RR`, `ZZ` for blackboard bold sets.
  - Greek letters are written unescaped: `theta`, `pi`, `phi`, `lambda`.
  - Chemical shorthands (`CO`, `CH`, `CaCO`, `HCO`, `N_2O`, `H_2CO`, `H_2O`) are defined once in `content/preamble.typ` and propagated automatically to both Typst CLI and Typst-WASM.
- **Inline vector diagrams**: use built-in primitives (`box`, `place`, `line`, `circle`, `rect`, `text(size: ...)`) and avoid `#set text(...)` or `#set page(...)` inside diagrams.
