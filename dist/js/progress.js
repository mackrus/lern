import { State } from "./state.js";
import { UI, translate, attachTwoStepConfirm } from "./ui.js";
import { ThemeManager } from "./theme.js";
import { escapeHtml } from "./html.js";
import { findCourseInfo } from "./course-meta.js";

/**
 * Classify a topic based on cumulative correct/total counts.
 * Returns "unseen" | "weakness" | "developing" | "strength".
 */
export function classifyTopic(correct, total) {
    if (!total || total <= 0) return "unseen";
    const pct = Math.round((correct / total) * 100);
    if (pct >= 80 && total >= 2) return "strength";
    if (pct < 50) return "weakness";
    return "developing";
}

function normalizeStats(rawStats) {
    return (rawStats && typeof rawStats === "object") ? rawStats : {};
}

function normalizeHistory(rawHistory) {
    if (!rawHistory || typeof rawHistory !== "object") {
        return { questions: {}, sessions: [] };
    }
    return {
        questions: (rawHistory.questions && typeof rawHistory.questions === "object") ? rawHistory.questions : {},
        sessions: Array.isArray(rawHistory.sessions) ? rawHistory.sessions : [],
    };
}

/**
 * Build a full progress summary for a single course. Pure function (no DOM access).
 */
export function getCourseSummary(courseName, courseInfo = null, rawStats = null, rawHistory = null) {
    const stats = normalizeStats(rawStats);
    const history = normalizeHistory(rawHistory);

    const strengths = [];
    const developing = [];
    const weaknesses = [];
    let totalCorrect = 0;
    let totalAttempts = 0;
    let lastPracticed = 0;

    const topicEntries = [];
    for (const topic of Object.keys(stats)) {
        const entry = stats[topic];
        if (!entry || typeof entry !== "object") continue;
        const correct = Number(entry.correct) || 0;
        const total = Number(entry.total) || 0;
        const lp = Number(entry.lastPracticed) || 0;
        if (lp > lastPracticed) lastPracticed = lp;
        totalCorrect += correct;
        totalAttempts += total;

        const pct = total > 0 ? Math.round((correct / total) * 100) : 0;
        const status = classifyTopic(correct, total);
        const item = { topic, correct, total, pct, status, lastPracticed: lp };
        topicEntries.push(item);

        if (status === "strength") strengths.push(item);
        else if (status === "weakness") weaknesses.push(item);
        else if (status === "developing") developing.push(item);
    }

    const overallPct = totalAttempts > 0 ? Math.round((totalCorrect / totalAttempts) * 100) : null;

    const questionIds = Array.isArray(courseInfo?.data)
        ? courseInfo.data.map(q => q?.id).filter(Boolean)
        : [];
    const allTopicSet = new Set();
    if (Array.isArray(courseInfo?.data)) {
        courseInfo.data.forEach(q => {
            if (Array.isArray(q?.topics)) q.topics.forEach(t => allTopicSet.add(t));
        });
    }
    const practicedTopics = new Set(topicEntries.map(t => t.topic));
    const unseenTopics = Array.from(allTopicSet).filter(t => !practicedTopics.has(t)).sort();

    const missedQuestionIds = Object.keys(history.questions).filter(
        id => history.questions[id]?.lastResult === "incorrect"
    );
    const seenIds = Object.keys(history.questions);
    const seenCount = questionIds.length > 0
        ? questionIds.filter(id => Boolean(history.questions[id])).length
        : seenIds.length;
    const totalQuestions = Number(courseInfo?.question_count) || questionIds.length || 0;
    const coveragePct = totalQuestions > 0 ? Math.min(100, Math.round((seenCount / totalQuestions) * 100)) : 0;
    const unseenQuestionIds = questionIds.filter(id => !history.questions[id]);

    const recentSessions = history.sessions.slice(-10);
    if (recentSessions.length > 0) {
        const latestSessionTs = Number(recentSessions[recentSessions.length - 1]?.ts) || 0;
        if (latestSessionTs > lastPracticed) lastPracticed = latestSessionTs;
    }

    return {
        courseName,
        overallPct,
        totalCorrect,
        totalAttempts,
        seenCount,
        totalQuestions,
        coveragePct,
        strengths,
        developing,
        weaknesses,
        unseenTopics,
        missedQuestionIds,
        unseenQuestionIds,
        recentSessions,
        lastPracticed,
        hasData: totalAttempts > 0 || seenIds.length > 0 || history.sessions.length > 0,
    };
}

/**
 * Determine the highest-leverage next practice action for a course summary.
 * Priority: weak topics -> missed questions -> unseen questions -> mock exam.
 */
export function getNextAction(summary) {
    if (!summary) return null;
    if (summary.weaknesses.length > 0) {
        const sortedWeak = [...summary.weaknesses].sort((a, b) => a.pct - b.pct || b.total - a.total);
        const topTopics = sortedWeak.slice(0, 5).map(t => t.topic);
        return {
            type: "practice_weak",
            courseName: summary.courseName,
            label: `Practice Weak Topics (${summary.weaknesses.length})`,
            reason: `Lowest: ${sortedWeak[0].topic} (${sortedWeak[0].pct}%)`,
            mode: "topic",
            selectedTopics: topTopics,
        };
    }
    if (summary.missedQuestionIds.length > 0) {
        return {
            type: "retry_missed",
            courseName: summary.courseName,
            label: `Retry Missed Questions (${summary.missedQuestionIds.length})`,
            reason: `${summary.missedQuestionIds.length} previously missed ${summary.missedQuestionIds.length === 1 ? "question" : "questions"} ready for review`,
            mode: "missed",
            selectedTopics: null,
        };
    }
    if (summary.totalQuestions > 0 && summary.coveragePct < 100) {
        const remaining = Math.max(0, summary.totalQuestions - summary.seenCount);
        return {
            type: "practice_unseen",
            courseName: summary.courseName,
            label: `Practice Unseen (${remaining})`,
            reason: `${summary.coveragePct}% of questions covered so far`,
            mode: "unseen",
            selectedTopics: null,
        };
    }
    return {
        type: "mock_exam",
        courseName: summary.courseName,
        label: "Take a Mock Exam",
        reason: "All topics covered — test retention under timed conditions",
        mode: "exam",
        selectedTopics: null,
    };
}

/**
 * Aggregate progress across all courses in the manifest. Pure function.
 */
export function getGlobalSummary(coursesData, getStatsFn, getHistoryFn) {
    let totalCorrect = 0;
    let totalAnswered = 0;
    let coursesStarted = 0;
    let totalCourses = 0;
    let totalWeakTopics = 0;
    const courses = [];

    if (coursesData && typeof coursesData === "object") {
        for (const categoryName of Object.keys(coursesData)) {
            const catCourses = coursesData[categoryName] || {};
            for (const courseName of Object.keys(catCourses)) {
                totalCourses++;
                const courseInfo = catCourses[courseName];
                const stats = getStatsFn ? getStatsFn(courseName) : null;
                const history = getHistoryFn ? getHistoryFn(courseName) : null;
                const summary = getCourseSummary(courseName, courseInfo, stats, history);
                summary.categoryName = categoryName;

                if (summary.hasData) {
                    coursesStarted++;
                    totalCorrect += summary.totalCorrect;
                    totalAnswered += summary.totalAttempts;
                    totalWeakTopics += summary.weaknesses.length;
                }
                courses.push(summary);
            }
        }
    }

    const overallPct = totalAnswered > 0 ? Math.round((totalCorrect / totalAnswered) * 100) : null;

    // Pick highest-priority recommendation across started courses
    const started = courses.filter(c => c.hasData);
    let topRecommendation = null;
    if (started.length > 0) {
        const candidates = started.map(c => ({ summary: c, action: getNextAction(c) }));
        const priority = { practice_weak: 0, retry_missed: 1, practice_unseen: 2, mock_exam: 3 };
        candidates.sort((a, b) => {
            const pa = priority[a.action.type] ?? 9;
            const pb = priority[b.action.type] ?? 9;
            if (pa !== pb) return pa - pb;
            return (b.summary.weaknesses.length - a.summary.weaknesses.length)
                || ((a.summary.overallPct ?? 100) - (b.summary.overallPct ?? 100));
        });
        topRecommendation = candidates[0].action;
    }

    // Sort course rows: started with weaknesses first, then started, then unstarted
    courses.sort((a, b) => {
        if (a.hasData !== b.hasData) return a.hasData ? -1 : 1;
        if (a.hasData && b.hasData) {
            if (b.weaknesses.length !== a.weaknesses.length) return b.weaknesses.length - a.weaknesses.length;
            return (a.overallPct ?? 100) - (b.overallPct ?? 100);
        }
        return a.courseName.localeCompare(b.courseName);
    });

    return {
        totalAnswered,
        totalCorrect,
        overallPct,
        coursesStarted,
        totalCourses,
        totalWeakTopics,
        courses,
        topRecommendation,
    };
}

function sortTopicItems(items, sortBy) {
    const copy = [...items];
    if (sortBy === "strongest") {
        return copy.sort((a, b) => b.pct - a.pct || b.total - a.total || a.topic.localeCompare(b.topic));
    }
    if (sortBy === "recent") {
        return copy.sort((a, b) => b.lastPracticed - a.lastPracticed || a.topic.localeCompare(b.topic));
    }
    if (sortBy === "alpha") {
        return copy.sort((a, b) => a.topic.localeCompare(b.topic));
    }
    // default: weakest first
    return copy.sort((a, b) => a.pct - b.pct || b.total - a.total || a.topic.localeCompare(b.topic));
}

function renderTopicGroupHtml(title, items, statusClass, showPracticeBtn) {
    if (!items || items.length === 0) return "";
    const rows = items.map(item => `
        <div class="stat-row">
            <div class="stat-header">
                <span class="stat-topic-name">${escapeHtml(item.topic)}</span>
                <span class="stat-header-right">
                    <span class="stat-metric">${item.correct}/${item.total} (${item.pct}%)</span>
                    ${showPracticeBtn ? `<button type="button" class="topic-practice-btn" data-topic="${escapeHtml(item.topic)}">Practice →</button>` : ""}
                </span>
            </div>
            <div class="stat-bar-bg">
                <div class="stat-bar-fill ${statusClass}" style="width: ${item.pct}%"></div>
            </div>
        </div>
    `).join("");

    return `
        <section class="topic-group">
            <div class="topic-group-header">
                <h3>${escapeHtml(title)}</h3>
                <span class="meta-pill">${items.length}</span>
            </div>
            <div class="topic-group-list">${rows}</div>
        </section>
    `;
}

export const Progress = {
    async launchAction(action) {
        if (!action || !action.courseName) return;
        const { Navigation } = await import("./navigation.js");
        const { categoryName } = findCourseInfo(State.coursesData, action.courseName, State.currentCategory);
        if (categoryName) {
            State.currentCategory = categoryName;
            await State.loadCourseData(categoryName, action.courseName);
        }
        const opts = action.selectedTopics && action.selectedTopics.length > 0
            ? { selectedTopics: action.selectedTopics }
            : null;
        Navigation.startQuiz(action.courseName, action.mode, opts);
    },

    async showOverview() {
        const { Navigation } = await import("./navigation.js");
        UI.updateCourseTheme(null);
        Navigation.hideAllSections();
        const view = document.getElementById("progress-view");
        if (!view) return;
        view.style.display = "block";

        const global = getGlobalSummary(
            State.coursesData,
            name => State.getCumulativeStats(name),
            name => State.getCourseHistory(name)
        );

        const recoHtml = global.topRecommendation ? `
            <div class="progress-reco-card">
                <div class="progress-reco-body">
                    <span class="meta-pill">Recommended Next · ${escapeHtml(global.topRecommendation.courseName)}</span>
                    <div class="progress-reco-title">${escapeHtml(global.topRecommendation.label)}</div>
                    <div class="progress-reco-reason">${escapeHtml(global.topRecommendation.reason)}</div>
                </div>
                <button type="button" id="progress-reco-btn" class="alternative progress-reco-btn">Practice Now →</button>
            </div>
        ` : `
            <div class="progress-reco-card empty">
                <div class="progress-reco-body">
                    <span class="meta-pill">No Progress Recorded Yet</span>
                    <div class="progress-reco-reason">Complete and grade a quiz in any course to track strengths, weaknesses, and recommended next steps.</div>
                </div>
            </div>
        `;

        const rowsHtml = global.courses.map(c => {
            const discipline = ThemeManager.resolveDiscipline(c.categoryName || c.courseName);
            const accText = c.overallPct !== null ? `${c.overallPct}%` : "—";
            const covText = c.totalQuestions > 0 ? `${c.seenCount}/${c.totalQuestions}` : `${c.seenCount} seen`;
            const weakText = c.weaknesses.length > 0
                ? `<span class="weak-badge">${c.weaknesses.length} weak</span>`
                : "";
            return `
                <button type="button" class="alternative category-row progress-course-row" data-discipline="${escapeHtml(discipline)}" data-course="${escapeHtml(c.courseName)}">
                    <span class="category-row-left">
                        <span class="category-dot" aria-hidden="true"></span>
                        <span class="category-row-title">${escapeHtml(c.courseName)}</span>
                    </span>
                    <span class="category-row-right">
                        ${weakText}
                        <span class="meta-pill">${escapeHtml(accText)} · ${escapeHtml(covText)}</span>
                        <span class="category-arrow" aria-hidden="true">→</span>
                    </span>
                </button>
            `;
        }).join("");

        view.innerHTML = `
            <div class="progress-header">
                <button type="button" id="progress-back-btn">← Back to Menu</button>
                <h1>Progress</h1>
            </div>
            <div class="progress-kpi-grid">
                <div class="progress-kpi">
                    <span class="meta-pill">Answered</span>
                    <span class="progress-kpi-val">${global.totalAnswered}</span>
                </div>
                <div class="progress-kpi">
                    <span class="meta-pill">Accuracy</span>
                    <span class="progress-kpi-val">${global.overallPct !== null ? `${global.overallPct}%` : "—"}</span>
                </div>
                <div class="progress-kpi">
                    <span class="meta-pill">Courses</span>
                    <span class="progress-kpi-val">${global.coursesStarted}/${global.totalCourses}</span>
                </div>
                <div class="progress-kpi">
                    <span class="meta-pill">Weak Topics</span>
                    <span class="progress-kpi-val${global.totalWeakTopics > 0 ? " is-danger" : ""}">${global.totalWeakTopics}</span>
                </div>
            </div>
            ${recoHtml}
            <div class="topic-group-header" style="margin-top: 2rem;">
                <h3>Courses</h3>
                <span class="meta-pill">${global.totalCourses}</span>
            </div>
            <div class="category-list">${rowsHtml}</div>
        `;

        const backBtn = document.getElementById("progress-back-btn");
        if (backBtn) backBtn.onclick = () => Navigation.showMenu();

        const recoBtn = document.getElementById("progress-reco-btn");
        if (recoBtn && global.topRecommendation) {
            recoBtn.onclick = () => this.launchAction(global.topRecommendation);
        }

        view.querySelectorAll(".progress-course-row").forEach(btn => {
            btn.onclick = () => {
                const name = btn.dataset.course;
                if (name) this.showCourseDetail(name);
            };
        });

        Navigation.syncHash("#progress");
        window.scrollTo(0, 0);
    },

    async showCourseDetail(courseName, sortBy = "weakest") {
        const { Navigation } = await import("./navigation.js");
        const { categoryName, courseInfo } = findCourseInfo(State.coursesData, courseName, State.currentCategory);
        if (categoryName) {
            State.currentCategory = categoryName;
            UI.updateCourseTheme(categoryName);
            if (!courseInfo?.data) {
                try {
                    await State.loadCourseData(categoryName, courseName);
                } catch (err) {
                    console.warn("Could not load course data for progress detail:", err);
                }
            }
        }

        const resolved = findCourseInfo(State.coursesData, courseName, categoryName).courseInfo;
        Navigation.hideAllSections();
        const view = document.getElementById("progress-view");
        if (!view) return;
        view.style.display = "block";

        const isSe = courseName === "Växtkännedom (Svenska)";
        const stats = State.getCumulativeStats(courseName);
        const history = State.getCourseHistory(courseName);
        const summary = getCourseSummary(courseName, resolved, stats, history);
        const nextAction = getNextAction(summary);

        const weakSorted = sortTopicItems(summary.weaknesses, sortBy);
        const devSorted = sortTopicItems(summary.developing, sortBy);
        const strSorted = sortTopicItems(summary.strengths, sortBy);

        const trendHtml = summary.recentSessions.length > 0 ? `
            <section class="topic-group">
                <div class="topic-group-header">
                    <h3>Recent Sessions</h3>
                    <span class="meta-pill">Last ${summary.recentSessions.length}</span>
                </div>
                <div class="session-trend">
                    ${summary.recentSessions.map(s => {
                        const cls = s.pct >= 80 ? "strength" : (s.pct < 50 ? "weakness" : "developing");
                        const title = `${s.mode || "quiz"}: ${s.score}/${s.total} (${s.pct}%)`;
                        return `
                            <div class="session-bar-col" title="${escapeHtml(title)}">
                                <div class="session-bar-track">
                                    <div class="session-bar ${cls}" style="height: ${Math.max(4, s.pct)}%"></div>
                                </div>
                                <span class="session-bar-label">${s.pct}%</span>
                            </div>
                        `;
                    }).join("")}
                </div>
            </section>
        ` : "";

        const unseenCount = summary.unseenQuestionIds.length || Math.max(0, summary.totalQuestions - summary.seenCount);
        const actionsHtml = `
            <div class="progress-actions">
                <button type="button" id="prog-weak-btn" class="alternative" ${summary.weaknesses.length === 0 ? "disabled" : ""}>
                    Practice Weak Topics (${summary.weaknesses.length})
                </button>
                <button type="button" id="prog-missed-btn" class="alternative" ${summary.missedQuestionIds.length === 0 ? "disabled" : ""}>
                    Retry Missed (${summary.missedQuestionIds.length})
                </button>
                <button type="button" id="prog-unseen-btn" class="alternative" ${unseenCount === 0 ? "disabled" : ""}>
                    Practice Unseen (${unseenCount})
                </button>
            </div>
        `;

        const unseenTopicsHtml = summary.unseenTopics.length > 0 ? `
            <section class="topic-group">
                <div class="topic-group-header">
                    <h3>Not Yet Practiced</h3>
                    <span class="meta-pill">${summary.unseenTopics.length}</span>
                </div>
                <div class="unseen-topics-list">
                    ${summary.unseenTopics.map(t => `<button type="button" class="unseen-topic-chip" data-topic="${escapeHtml(t)}">${escapeHtml(t)}</button>`).join("")}
                </div>
            </section>
        ` : "";

        const emptyMsg = !summary.hasData ? `
            <p class="progress-empty">${isSe ? "Ingen statistik registrerad ännu." : "No stats recorded yet for this course."}</p>
        ` : "";

        view.innerHTML = `
            <div class="progress-header">
                <button type="button" id="progress-overview-btn">← All Progress</button>
                <h1>${escapeHtml(courseName)}</h1>
            </div>
            <div class="progress-kpi-grid three">
                <div class="progress-kpi">
                    <span class="meta-pill">Accuracy</span>
                    <span class="progress-kpi-val">${summary.overallPct !== null ? `${summary.overallPct}%` : "—"}</span>
                </div>
                <div class="progress-kpi">
                    <span class="meta-pill">Coverage</span>
                    <span class="progress-kpi-val">${summary.totalQuestions > 0 ? `${summary.seenCount}/${summary.totalQuestions}` : summary.seenCount}</span>
                </div>
                <div class="progress-kpi">
                    <span class="meta-pill">Missed</span>
                    <span class="progress-kpi-val${summary.missedQuestionIds.length > 0 ? " is-danger" : ""}">${summary.missedQuestionIds.length}</span>
                </div>
            </div>
            ${actionsHtml}
            ${trendHtml}
            ${emptyMsg}
            ${(weakSorted.length + devSorted.length + strSorted.length) > 0 ? `
                <div class="topic-controls">
                    <span class="meta-pill">Topic Mastery</span>
                    <select id="topic-sort-select" class="topic-sort-select" aria-label="Sort topics">
                        <option value="weakest"${sortBy === "weakest" ? " selected" : ""}>Weakest first</option>
                        <option value="strongest"${sortBy === "strongest" ? " selected" : ""}>Strongest first</option>
                        <option value="recent"${sortBy === "recent" ? " selected" : ""}>Most recent</option>
                        <option value="alpha"${sortBy === "alpha" ? " selected" : ""}>A–Z</option>
                    </select>
                </div>
            ` : ""}
            ${renderTopicGroupHtml("Needs Practice (< 50%)", weakSorted, "weakness", true)}
            ${renderTopicGroupHtml("Developing (50–79%)", devSorted, "developing", true)}
            ${renderTopicGroupHtml("Strengths (≥ 80%)", strSorted, "strength", false)}
            ${unseenTopicsHtml}
            <div class="progress-footer">
                <button type="button" id="progress-reset-btn" style="color: var(--color-danger); font-size: 0.9rem;">
                    ${escapeHtml(translate("reset_all_stats", isSe))}
                </button>
            </div>
        `;

        const overviewBtn = document.getElementById("progress-overview-btn");
        if (overviewBtn) overviewBtn.onclick = () => this.showOverview();

        const sortSelect = document.getElementById("topic-sort-select");
        if (sortSelect) {
            sortSelect.onchange = () => this.showCourseDetail(courseName, sortSelect.value);
        }

        const weakBtn = document.getElementById("prog-weak-btn");
        if (weakBtn && summary.weaknesses.length > 0) {
            weakBtn.onclick = () => this.launchAction(nextAction.type === "practice_weak" ? nextAction : {
                courseName,
                mode: "topic",
                selectedTopics: weakSorted.map(t => t.topic),
            });
        }

        const missedBtn = document.getElementById("prog-missed-btn");
        if (missedBtn && summary.missedQuestionIds.length > 0) {
            missedBtn.onclick = () => this.launchAction({ courseName, mode: "missed" });
        }

        const unseenBtn = document.getElementById("prog-unseen-btn");
        if (unseenBtn && unseenCount > 0) {
            unseenBtn.onclick = () => this.launchAction({ courseName, mode: "unseen" });
        }

        view.querySelectorAll(".topic-practice-btn, .unseen-topic-chip").forEach(btn => {
            btn.onclick = () => {
                const topic = btn.dataset.topic;
                if (topic) this.launchAction({ courseName, mode: "topic", selectedTopics: [topic] });
            };
        });

        const resetBtn = document.getElementById("progress-reset-btn");
        if (resetBtn) {
            attachTwoStepConfirm(resetBtn, {
                confirmLabel: isSe ? "Klicka igen för att nollställa" : "Click again to reset stats",
                onConfirm: () => {
                    State.resetCumulativeStats(courseName);
                    this.showCourseDetail(courseName, sortBy);
                },
            });
        }

        Navigation.syncHash(`#progress/${encodeURIComponent(courseName)}`);
        window.scrollTo(0, 0);
    },
};
