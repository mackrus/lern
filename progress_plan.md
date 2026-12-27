# Progress Interface Plan (`progress_plan.md`)

Plan for adding a dedicated **`dist/js/progress.js`** module and hash-routed **Progress** views (`#progress` and `#progress/<course>`) so learners can track strengths, weaknesses, coverage, and immediately launch the highest-leverage next practice session.

All changes stay **offline-first** (zero CDNs), follow Lern's unified **JetBrains Mono** minimalist aesthetic, use **`escapeHtml()`** for all dynamic HTML interpolations, and use **`attachTwoStepConfirm()`** for destructive actions.

---

## 1. Richer Local Progress Data (`dist/js/state.js` & `dist/js/main.js`)

Currently `lern_cumulative_stats_<courseName>` only stores `{ [topic]: { correct, total } }`, which cannot measure course coverage, track missed questions, or show trends over time.

### Data Model
- **Keep `lern_cumulative_stats_<courseName>` backward-compatible** (never wipe existing user stats):
  - Extend each entry with optional `lastPracticed` (Unix ms timestamp): `{ correct, total, lastPracticed }`.
- **Add `lern_history_<courseName>`** (updated whenever a quiz is graded in `dist/js/main.js`):
  ```json
  {
    "questions": {
      "<questionId>": {
        "attempts": 2,
        "correct": 1,
        "lastResult": "correct",
        "lastSeen": 1735300000000
      }
    },
    "sessions": [
      { "ts": 1735300000000, "mode": "practice", "score": 8, "total": 10, "pct": 80 }
    ]
  }
  ```
  - Cap `sessions` to the **last 20** graded sessions (ring buffer).
  - Use `safeLocalStorageSet()` for quota safety.

### State API Additions (`dist/js/state.js`)
- `recordQuizHistory(courseName, { mode, score, total, questionResults })`
- `getCourseHistory(courseName)` — safe JSON parse returning `{ questions: {}, sessions: [] }` on missing/corrupt data.
- `resetCourseHistory(courseName)`
- Wire `lern_history_*` into:
  - `State.migrateAndCleanup()` (prune orphaned course keys).
  - `State.resetCumulativeStats()` (or combined `resetCourseStats()`).
  - `Purge All Data` handler.

---

## 2. New Module: `dist/js/progress.js`

Extract progress analytics, recommendation logic, and rendering out of `dist/js/navigation.js` (replacing `showCumulativeStatsView()` and retiring `#stats-modal`).

### Pure Analytics Helpers (unit-testable, no DOM dependency)
- **`classifyTopic(correct, total)`**:
  - `total === 0` → `"unseen"`
  - `pct >= 80 && total >= 2` → `"strength"`
  - `pct < 50` → `"weakness"`
  - otherwise (`50–79%`, or `≥ 80%` on a single attempt) → `"developing"`
- **`getCourseSummary(courseName, courseInfo, stats, history)`**:
  - Overall accuracy (`totalCorrect / totalAttempts`)
  - Course coverage (`seenCount / totalQuestions`)
  - Grouped topics: `{ weaknesses, developing, strengths, unseen }`
  - `missedQuestionIds`: question IDs where `lastResult === "incorrect"`
  - `unseenQuestionIds`: IDs present in loaded course data not yet in `history.questions`
  - Recent `sessions` (latest 10 for the trend strip)
- **`getNextAction(summary)`**:
  1. Weak topics exist → **Practice Weak Topics**
  2. Missed questions exist → **Retry Missed Questions**
  3. Coverage `< 100%` → **Practice Unseen Questions**
  4. Otherwise → **Take a Mock Exam / Refresh Oldest Topics**
- **`getGlobalSummary(coursesData)`**:
  - Total questions answered, overall accuracy, courses started (`X / Y`), total weak topics, and highest-priority recommendation across all courses.

### Views (Hash-Routed)
1. **Global Overview (`#progress`)** — reachable from a quiet `Progress` button in `#header`:
   - Compact 4-stat summary row: `Answered`, `Accuracy`, `Courses Started`, `Weak Topics`.
   - **Recommended Next** card highlighting the highest-priority weakness/action across all courses with a one-click `Practice Now →` button.
   - Clean single-column course list (matching `.category-row` aesthetic): discipline dot, course name, accuracy %, coverage (`18/60`), weak-topic count, and quiet `→` arrow leading to `#progress/<course>`.
   - Empty state guiding the user to pick a course when no stats exist yet.

2. **Course Detail (`#progress/<course>`)** — reachable from `#progress`, course cards, or Mode Selection:
   - Header with `← Back` and course title.
   - KPI summary row (`Accuracy`, `Coverage`, `Missed`) + compact bar strip of the last 10 session scores.
   - **Quick-Launch Action Bar**:
     - `Practice Weak Topics (N)`
     - `Retry Missed Questions (M)`
     - `Practice Unseen`
   - **Grouped Topic Mastery** with sort control (*Weakest first*, *Strongest first*, *Most recent*, *A–Z*):
     - **Needs Practice (`< 50%`)** — `--color-danger` bar + inline `Practice →` button per topic.
     - **Developing (`50–79%`)** — `--color-warning` bar + inline `Practice →` button per topic.
     - **Strengths (`≥ 80%`)** — `--color-success` bar.
     - **Not Yet Practiced** — muted list of untouched topics so blind spots are immediately visible.
   - Two-step `Reset Course Stats` button via `attachTwoStepConfirm()`.

---

## 3. Routing, Quiz Modes & UI Integration

### `dist/index.html`
- Add a quiet `Progress` button inside `#header` beside `#theme-toggle`.
- Add `<div id="progress-view" style="display: none;"></div>` inside `#app-content`.
- Remove the retired `#stats-modal` markup.

### `dist/js/navigation.js`
- Extend `hideAllSections()` to include `"progress-view"`.
- Extend `handleHashChange()` to handle:
  - `#progress` → `Progress.showOverview()`
  - `#progress/<course>` → `Progress.showCourseDetail(course)` (auto-resolving category via `findCourseInfo()`).
- Add two targeted quiz modes in `startQuiz()`:
  - `"missed"` — filters to questions whose `history.questions[id]?.lastResult === "incorrect"`.
  - `"unseen"` — filters to questions absent from `history.questions`.
- In `showCategoryCourses()`:
  - Display a subtle inline progress hint (`72% · 18/60`) via `.meta-pill` when stats exist for a course.
  - Replace the `📈` emoji button with a clean `Progress` trigger routing to `#progress/<course>`.
- Delegate `showCumulativeStatsView()` to `Progress.showCourseDetail(courseName)` (or remove callers once updated).

### `dist/css/app.css`
- Style `.progress-summary-grid`, `.progress-reco-card`, `.session-trend` / `.session-bar`, `.topic-group`, `.topic-group-header`, `.topic-sort-select`, `.topic-practice-btn`, and semantic `.stat-bar-fill.{strength,developing,weakness}` using `--color-success`, `--color-warning`, and `--color-danger` so both dark and light modes stay crisp and legible.
- Keep responsive stacking below `640px`.

---

## 4. Verification Plan

1. **New test suite: `tests/test_progress.js`** (wired into `npm run test:all` in `package.json`):
   - `classifyTopic()` edge cases (`0` attempts, `1/1` single attempt → `"developing"`, `2/2` → `"strength"`, `49%` → `"weakness"`, `50%` → `"developing"`, `80%` → `"strength"`).
   - Backward-compatible reading of legacy `lern_cumulative_stats_*` without `lastPracticed`.
   - `sessions` ring buffer capped at 20 entries.
   - `getNextAction()` priority order (weak → missed → unseen → mock exam / refresh).
   - Orphaned `lern_history_*` pruning in `migrateAndCleanup()`.
   - HTML escaping check for topic names rendered by `progress.js`.
2. **Syntax & full test gate**:
   ```bash
   node --check dist/js/progress.js dist/js/state.js dist/js/navigation.js dist/js/main.js && npm run test:all
   ```
   Verify 33/33 Rust tests and all Node suites (including `test_progress.js`) pass with 0 failures.
3. **Live browser verification**:
   - Inspect `#progress` and `#progress/<course>` in both dark and light modes on `http://localhost:8001`.
   - Confirm zero console errors and verify one-click launches for `Practice Weak Topics`, `Retry Missed Questions`, and per-topic `Practice →`.
