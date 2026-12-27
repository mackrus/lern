import assert from "assert";

// Provide in-memory localStorage mock before importing State
const store = new Map();
globalThis.localStorage = {
    get length() { return store.size; },
    key(i) { return Array.from(store.keys())[i] ?? null; },
    getItem(k) { return store.has(k) ? store.get(k) : null; },
    setItem(k, v) { store.set(String(k), String(v)); },
    removeItem(k) { store.delete(String(k)); },
    clear() { store.clear(); },
};

const { State } = await import("../dist/js/state.js");
const { classifyTopic, getCourseSummary, getNextAction, getGlobalSummary } = await import("../dist/js/progress.js");
const { escapeHtml } = await import("../dist/js/html.js");

console.log("Running progress analytics & storage tests...");

// 1. classifyTopic edge cases
assert.strictEqual(classifyTopic(0, 0), "unseen");
assert.strictEqual(classifyTopic(1, 1), "developing", "1/1 single attempt should be developing, not strength");
assert.strictEqual(classifyTopic(2, 2), "strength");
assert.strictEqual(classifyTopic(4, 5), "strength", "80% with >=2 attempts should be strength");
assert.strictEqual(classifyTopic(49, 100), "weakness");
assert.strictEqual(classifyTopic(50, 100), "developing");
assert.strictEqual(classifyTopic(79, 100), "developing");
assert.strictEqual(classifyTopic(80, 100), "strength");
console.log("  ✓ classifyTopic handles all thresholds and single-attempt guard");

// 2. Legacy lern_cumulative_stats_* backward compatibility (no lastPracticed)
localStorage.clear();
localStorage.setItem("lern_cumulative_stats_Physics", JSON.stringify({
    Mechanics: { correct: 1, total: 4 },
    Optics: { correct: 5, total: 5 },
}));
const legacySummary = getCourseSummary("Physics", { question_count: 10 }, State.getCumulativeStats("Physics"), State.getCourseHistory("Physics"));
assert.strictEqual(legacySummary.overallPct, 67);
assert.strictEqual(legacySummary.weaknesses.length, 1);
assert.strictEqual(legacySummary.weaknesses[0].topic, "Mechanics");
assert.strictEqual(legacySummary.strengths.length, 1);
assert.strictEqual(legacySummary.strengths[0].topic, "Optics");
console.log("  ✓ Legacy cumulative stats load without lastPracticed");

// 3. recordQuizHistory question tracking + 20-session ring buffer cap
localStorage.clear();
for (let i = 0; i < 25; i++) {
    State.recordQuizHistory("Math", {
        mode: "practice",
        score: i % 5,
        total: 5,
        questionResults: [
            { id: `q_${i % 3}`, correct: i % 2 === 0 },
        ],
    });
}
const hist = State.getCourseHistory("Math");
assert.strictEqual(hist.sessions.length, 20, "sessions must be capped at 20");
assert.strictEqual(hist.questions.q_0.attempts, 9);
assert.strictEqual(hist.questions.q_0.lastResult, "correct");
assert.strictEqual(hist.questions.q_2.lastResult, "incorrect");
console.log("  ✓ recordQuizHistory tracks per-question attempts and caps sessions at 20");

// 4. getNextAction priority: weak -> missed -> unseen -> mock_exam
const sWeak = getCourseSummary("C", { question_count: 4 }, { A: { correct: 1, total: 4 } }, { questions: { q1: { lastResult: "incorrect" } }, sessions: [] });
assert.strictEqual(getNextAction(sWeak).type, "practice_weak");

const sMissed = getCourseSummary("C", { question_count: 4 }, { A: { correct: 4, total: 4 } }, { questions: { q1: { lastResult: "incorrect" } }, sessions: [] });
assert.strictEqual(getNextAction(sMissed).type, "retry_missed");

const sUnseen = getCourseSummary("C", { question_count: 4 }, { A: { correct: 4, total: 4 } }, { questions: { q1: { lastResult: "correct" } }, sessions: [] });
assert.strictEqual(getNextAction(sUnseen).type, "practice_unseen");

const sComplete = getCourseSummary("C", { question_count: 1, data: [{ id: "q1", topics: ["A"] }] }, { A: { correct: 4, total: 4 } }, { questions: { q1: { lastResult: "correct" } }, sessions: [] });
assert.strictEqual(getNextAction(sComplete).type, "mock_exam");
console.log("  ✓ getNextAction follows weak -> missed -> unseen -> mock_exam priority");

// 5. getGlobalSummary aggregates correctly
const coursesData = {
    Mathematics: { Math: { question_count: 10 }, Calc: { question_count: 5 } },
};
const global = getGlobalSummary(
    coursesData,
    name => (name === "Math" ? { Algebra: { correct: 1, total: 5 } } : null),
    name => (name === "Math" ? { questions: { m1: { lastResult: "incorrect" } }, sessions: [] } : { questions: {}, sessions: [] })
);
assert.strictEqual(global.coursesStarted, 1);
assert.strictEqual(global.totalCourses, 2);
assert.strictEqual(global.totalAnswered, 5);
assert.strictEqual(global.overallPct, 20);
assert.strictEqual(global.totalWeakTopics, 1);
assert.strictEqual(global.topRecommendation.courseName, "Math");
assert.strictEqual(global.topRecommendation.type, "practice_weak");
console.log("  ✓ getGlobalSummary aggregates metrics and picks top recommendation");

// 6. migrateAndCleanup prunes orphaned lern_history_* keys
localStorage.clear();
localStorage.setItem("lern_history_Math", JSON.stringify({ questions: {}, sessions: [] }));
localStorage.setItem("lern_history_DeletedCourse", JSON.stringify({ questions: {}, sessions: [] }));
State.coursesData = coursesData;
State.migrateAndCleanup();
assert.ok(localStorage.getItem("lern_history_Math") !== null, "active course history must be kept");
assert.strictEqual(localStorage.getItem("lern_history_DeletedCourse"), null, "orphaned course history must be pruned");
console.log("  ✓ migrateAndCleanup prunes orphaned lern_history_* keys");

// 7. resetCumulativeStats clears both stats and history
localStorage.setItem("lern_cumulative_stats_Math", JSON.stringify({ A: { correct: 1, total: 1 } }));
State.resetCumulativeStats("Math");
assert.strictEqual(localStorage.getItem("lern_cumulative_stats_Math"), null);
assert.strictEqual(localStorage.getItem("lern_history_Math"), null);
console.log("  ✓ resetCumulativeStats resets both cumulative stats and history");

// 8. HTML escaping check for malicious topic names
const xssTopic = '<img src=x onerror="alert(1)">';
assert.ok(!escapeHtml(xssTopic).includes("<img"));
console.log("  ✓ escapeHtml neutralizes XSS payloads in topic names");

console.log("Progress tests passed!");
