import { State } from "./state.js";
import { UI, translate, attachTwoStepConfirm } from "./ui.js";
import { ThemeManager } from "./theme.js";
import { Progress, getCourseSummary } from "./progress.js";
import { Renderer } from "./render.js";
import { escapeHtml } from "./html.js";
import {
    findCourseInfo,
    getSubmoduleIds,
    resolveSubmoduleForMode,
    isFlexibleCourse,
} from "./course-meta.js";
import { 
    init_quiz, 
    restore_quiz_state,
    is_graded,
    get_current_question_index,
    set_question_index,
    grade_quiz,
    get_score,
    get_total_questions,
    get_topic_stats_json,
    get_incorrect_indices
} from "../pkg/lern.js";

export const Navigation = {
    _isApplyingHash: false,

    syncHash(hash) {
        if (typeof window === "undefined" || !window.location) return;
        if (this._isApplyingHash) return;
        if (window.location.hash !== hash) {
            window.location.hash = hash;
        }
    },

    async handleHashChange() {
        if (typeof window === "undefined" || !window.location) return false;
        const raw = (window.location.hash || "").replace(/^#/, "");
        if (!raw || raw === "menu") {
            this._isApplyingHash = true;
            try {
                this.showMenu();
            } finally {
                this._isApplyingHash = false;
            }
            return true;
        }

        const parts = raw.split("/").map(p => {
            try {
                return decodeURIComponent(p);
            } catch {
                return p;
            }
        });
        const [route, category, course, mode] = parts;

        this._isApplyingHash = true;
        try {
            if (route === "progress") {
                if (category) {
                    await Progress.showCourseDetail(category);
                } else {
                    await Progress.showOverview();
                }
                return true;
            }
            if (route === "category" && category && State.coursesData?.[category]) {
                this.showCategoryCourses(category);
                return true;
            }
            if (route === "course" && category && course && State.coursesData?.[category]?.[course]) {
                State.currentCategory = category;
                await State.loadCourseData(category, course);
                this.showModeSelection(course);
                return true;
            }
            if (route === "quiz" && category && course && mode && State.coursesData?.[category]?.[course]) {
                State.currentCategory = category;
                await State.loadCourseData(category, course);
                const saved = await State.loadAsync(course);
                const state = saved && saved.mode === mode ? saved : null;
                this.startQuiz(course, mode, state);
                return true;
            }
            this.showMenu();
            return true;
        } finally {
            this._isApplyingHash = false;
        }
    },

    hideAllSections() {
        const sections = [
            "menu", 
            "mode-selection", 
            "topic-selection", 
            "quiz", 
            "biology-mode-selection",
            "python-sandbox-view",
            "progress-view"
        ];
        sections.forEach(id => {
            const el = document.getElementById(id);
            if (el) el.style.display = "none";
        });
        // Default app-content to visible, will be hidden explicitly for quiz
        document.getElementById("app-content").style.display = "block";
    },

    showMenu() {
        State.currentCourse = null;
        State.currentCategory = null;
        State.currentMode = null;
        State.currentSavedState = null;
        State.currentBioParams = null;
        State.currentSelectedTopics = null;
        State.currentExamEndTime = null;
        State.numericalInputs = {};
        State.pythonInputs = {};
        State.pythonTestResults = {};
        if (State.examTimerInterval) clearInterval(State.examTimerInterval);
        localStorage.removeItem("lern_last_course");
        
        UI.updateCourseTheme(null);
        this.hideAllSections();
        document.getElementById("menu").style.display = "flex";

        UI.updateStorageUsage();
        this.renderCourseList();
        this.syncHash("#menu");
        window.scrollTo(0, 0);
    },

    renderCourseList() {
        const list = document.getElementById("course-list");
        list.innerHTML = "";

        if (!State.coursesData) {
            list.innerHTML = "<p>Error: No course data loaded.</p>";
            return;
        }

        const categoryList = document.createElement("div");
        categoryList.className = "category-list";

        for (const categoryName in State.coursesData) {
            const courseCount = Object.keys(State.coursesData[categoryName] || {}).length;
            const discipline = ThemeManager.resolveDiscipline(categoryName);

            const btn = document.createElement("button");
            btn.className = "alternative category-row";
            btn.dataset.discipline = discipline;
            btn.innerHTML = `
                <span class="category-row-left">
                    <span class="category-dot" aria-hidden="true"></span>
                    <span class="category-row-title">${escapeHtml(categoryName)}</span>
                </span>
                <span class="category-row-right">
                    <span class="meta-pill">${courseCount} ${courseCount === 1 ? "course" : "courses"}</span>
                    <span class="category-arrow" aria-hidden="true">→</span>
                </span>
            `;

            btn.onclick = () => {
                this.showCategoryCourses(categoryName);
            };

            categoryList.appendChild(btn);
        }
        list.appendChild(categoryList);
        window.scrollTo(0, 0);
    },

    showCategoryCourses(categoryName) {
        State.currentCategory = categoryName;
        UI.updateCourseTheme(categoryName);
        
        this.hideAllSections();
        document.getElementById("menu").style.display = "flex";

        const list = document.getElementById("course-list");
        list.innerHTML = "";

        // Header for the category
        const header = document.createElement("div");
        header.style.display = "flex";
        header.style.alignItems = "center";
        header.style.gap = "1rem";
        header.style.marginBottom = "2rem";
        header.innerHTML = `
            <button id="back-to-categories">← Back</button>
            <h1 style="margin: 0; padding-left: 1rem;">${escapeHtml(categoryName)}</h1>
        `;
        list.appendChild(header);

        document.getElementById("back-to-categories").onclick = () => this.showMenu();

        const category = State.coursesData[categoryName];
        
        for (const courseName in category) {
            const courseInfo = category[courseName];
            const container = document.createElement("div");
            container.className = "course-item-container";
            container.style.marginBottom = "1rem";

            const row = document.createElement("div");
            row.style.display = "flex";
            row.style.gap = "0.5rem";

            const btn = document.createElement("button");
            btn.className = "alternative";
            btn.style.flex = "1";

            const progress = State.load(courseName);
            const isInProgress = progress && !progress.graded;

            const isSe = courseName === "Växtkännedom (Svenska)";
            const badgeText = isInProgress ? translate("in_progress", isSe) : "";
            const qCount = courseInfo.question_count ?? courseInfo.data?.length ?? 0;
            const rawStats = State.getCumulativeStats(courseName);
            const rawHistory = State.getCourseHistory(courseName);
            const summary = getCourseSummary(courseName, courseInfo, rawStats, rawHistory);
            const countLabel = summary.hasData
                ? `${summary.overallPct !== null ? `${summary.overallPct}% · ` : ""}${summary.seenCount}/${qCount || summary.seenCount}`
                : (qCount > 0
                    ? `${qCount} ${isSe ? (qCount === 1 ? "fråga" : "frågor") : (qCount === 1 ? "question" : "questions")}`
                    : "");

            if (courseInfo.description || countLabel) {
                btn.classList.add("mode-btn");
                btn.innerHTML = `
                    <span class="mode-title-row">
                        <span class="mode-title">${escapeHtml(courseName)}${escapeHtml(badgeText)}</span>
                        ${countLabel ? `<span class="meta-pill">${escapeHtml(countLabel)}</span>` : ""}
                    </span>
                    ${courseInfo.description ? `<span class="mode-desc">${escapeHtml(courseInfo.description)}</span>` : ""}
                `;
            } else {
                btn.innerText = courseName + badgeText;
            }

            btn.onclick = async () => {
                if (btn.disabled) return;
                btn.disabled = true;
                const prevOpacity = btn.style.opacity;
                const titleEl = btn.querySelector?.(".mode-title");
                const prevTitleText = titleEl ? titleEl.innerText : btn.innerText;
                btn.style.opacity = "0.6";
                if (titleEl) titleEl.innerText = `${prevTitleText} · Loading…`;
                else btn.innerText = `${prevTitleText} · Loading…`;
                try {
                    await State.loadCourseData(categoryName, courseName);
                } catch (err) {
                    console.error("Failed to load course:", err);
                    return;
                } finally {
                    btn.disabled = false;
                    btn.style.opacity = prevOpacity;
                    if (titleEl) titleEl.innerText = prevTitleText;
                    else btn.innerText = prevTitleText;
                }
                const resolvedProgress = progress || await State.loadAsync(courseName);
                const resumeInProgress = resolvedProgress && !resolvedProgress.graded;
                if (resumeInProgress && categoryName !== "Programming") {
                    this.startQuiz(courseName, resolvedProgress.mode, resolvedProgress);
                } else {
                    this.showModeSelection(courseName);
                }
            };
            
            row.appendChild(btn);

            // Cumulative Progress Button
            if (summary.hasData) {
                const statsBtn = document.createElement("button");
                statsBtn.className = "alternative";
                statsBtn.style.width = "auto";
                statsBtn.style.fontSize = "0.85rem";
                statsBtn.style.padding = "0 1rem";
                statsBtn.innerText = isSe ? "Framsteg" : "Progress";
                statsBtn.onclick = (e) => {
                    e.stopPropagation();
                    Progress.showCourseDetail(courseName);
                };
                row.appendChild(statsBtn);
            }

            if (isInProgress) {
                const resetBtn = document.createElement("button");
                resetBtn.className = "alternative";
                resetBtn.style.width = "auto";
                resetBtn.innerText = "↺";
                resetBtn.title = isSe ? "Återställ framsteg" : "Reset progress";
                attachTwoStepConfirm(resetBtn, {
                    confirmLabel: isSe ? "Återställ?" : "Reset?",
                    onConfirm: () => {
                        State.clear(courseName);
                        this.showCategoryCourses(categoryName);
                    },
                });
                row.appendChild(resetBtn);
            }

            container.appendChild(row);
            list.appendChild(container);
        }
        this.syncHash(`#category/${encodeURIComponent(categoryName)}`);
        window.scrollTo(0, 0);
    },

    showModeSelection(courseName) {
        State.currentCourse = courseName;
        
        let categoryName = State.currentCategory;
        if (!categoryName) {
            for (const cat in State.coursesData) {
                if (State.coursesData[cat][courseName]) {
                    categoryName = cat;
                    break;
                }
            }
        }
        State.currentCategory = categoryName;

        UI.updateCourseTheme(categoryName || courseName);
        this.hideAllSections();

        const { courseInfo } = findCourseInfo(State.coursesData, courseName, categoryName);
        if (categoryName) {
            this.syncHash(`#course/${encodeURIComponent(categoryName)}/${encodeURIComponent(courseName)}`);
        }
        if (isFlexibleCourse(courseInfo, categoryName)) {
            this.renderBiologyModeSelector(courseName);
        } else {
            this.renderPhysicsModeSelector(courseName);
        }
    },

    startQuiz(courseName, mode, state = null) {
        const isTimedExamMode = (m, info, qs) => {
            if (m === "exam") return true;
            const sub = resolveSubmoduleForMode(m, info, qs);
            return !!(sub && m === sub.id);
        };
        const filterForSubmodule = (nonPy, m, info) => {
            const sub = resolveSubmoduleForMode(m, info, nonPy);
            if (sub) return nonPy.filter(q => q.submodule === sub.id);
            if (m === "code_challenges") return nonPy;
            const subIds = getSubmoduleIds(info, nonPy);
            const regular = nonPy.filter(q => !subIds.has(q.submodule));
            return regular.length > 0 ? regular : nonPy;
        };

        State.currentCourse = courseName;
        State.currentMode = mode;
        State.setLastCourse(courseName);

        const isRestoring = !!(state && state.selections);

        if (isRestoring) {
            State.currentSavedState = state;
            State.numericalInputs = (state && state.numericalInputs) ? { ...state.numericalInputs } : {};
            State.pythonInputs = (state && state.pythonInputs) ? { ...state.pythonInputs } : {};
            State.pythonTestResults = (state && state.pythonTestResults) ? { ...state.pythonTestResults } : {};
            State.currentBioParams = state.bioParams || null;
            State.currentSelectedTopics = state.selectedTopics || null;
            State.currentExamEndTime = state.examEndTime || null;
        } else {
            State.currentSavedState = null;
            State.numericalInputs = {};
            State.pythonInputs = {};
            State.pythonTestResults = {};
            State.currentBioParams = (state && state.bioParams) ? state.bioParams : null;
            State.currentSelectedTopics = (state && state.selectedTopics) ? state.selectedTopics : null;
            State.currentExamEndTime = (state && state.examEndTime) ? state.examEndTime : (mode === "exam" || mode === "lab_exam" ? Date.now() + 5 * 60 * 60 * 1000 : null);
            localStorage.removeItem(`lern_progress_${courseName}`);
        }

        let categoryName = (state && state.category) ? state.category : State.currentCategory;
        let courseInfo = null;
        
        if (!categoryName || !State.coursesData?.[categoryName]?.[courseName]) {
            for (const cat in State.coursesData) {
                if (State.coursesData[cat][courseName]) {
                    categoryName = cat;
                    courseInfo = State.coursesData[cat][courseName];
                    break;
                }
            }
        } else {
            courseInfo = State.coursesData[categoryName] ? State.coursesData[categoryName][courseName] : null;
        }

        State.currentCategory = categoryName;
        UI.updateCourseTheme(categoryName);

        this.hideAllSections();
        document.getElementById("app-content").style.display = "none";
        document.getElementById("quiz").style.display = "block";

        let questions = [];

        if (isRestoring) {
            // RESTORE existing quiz state without re-randomizing
            if (state.questions && state.questions.length > 0) {
                if (isFlexibleCourse(courseInfo, categoryName)) {
                    if (typeof state.questions[0] === "number") {
                        const bioParams = state.bioParams || State.currentBioParams;
                        const courseData = courseInfo ? (courseInfo.data || []).map((plant, idx) => ({ ...plant, index: idx })) : [];
                        if (bioParams && courseData.length > 0 && State.Biology) {
                            const isSe = courseName === "Växtkännedom (Svenska)";
                            questions = state.questions.map((plantIndex, idx) => {
                                const plant = courseData[plantIndex];
                                if (!plant) return null;
                                return State.Biology.generateQuestion(
                                    plant, 
                                    idx, 
                                    bioParams.qAttr, 
                                    bioParams.aAttr, 
                                    bioParams.isTextInput, 
                                    isSe,
                                    courseData
                                );
                            }).filter(Boolean);
                        }
                    } else {
                        questions = state.questions;
                    }
                } else {
                    const fullQuestions = courseInfo ? (courseInfo.data || []) : [];
                    const qMap = new Map(fullQuestions.map(q => [q.id, q]));
                    questions = state.questions.map(id => (typeof id === "string" ? qMap.get(id) : id)).filter(Boolean);
                }
            } else {
                // Fallback for legacy state: preserve deterministic order without re-shuffling
                const rawQuestions = courseInfo ? (courseInfo.data || []) : [];
                const hasPythonChallenges = rawQuestions.some(q => q.question_type === "python_code");
                const nonPythonQuestions = (hasPythonChallenges && mode !== "code_challenges")
                    ? rawQuestions.filter(q => q.question_type !== "python_code")
                    : rawQuestions;
                const fullQuestions = filterForSubmodule(nonPythonQuestions, mode, courseInfo);
                const selectedTopics = state.selectedTopics || State.currentSelectedTopics;
                if (selectedTopics) {
                    questions = fullQuestions.filter(q => q.topics && q.topics.some(t => selectedTopics.includes(t)));
                } else if (mode === "theory") {
                    questions = fullQuestions;
                } else if (mode === "code_challenges") {
                    const pool = rawQuestions.filter(q => q.question_type === "python_code");
                    questions = pool.length > 0 ? pool : rawQuestions;
                } else if (mode === "practice" || mode === "lab_exam_practice") {
                    const pool = mode === "practice" ? fullQuestions.filter(q => q.label === "practice") : fullQuestions;
                    questions = (pool.length > 0 ? pool : fullQuestions).slice(0, 10);
                } else if (mode === "six_easy" || mode === "lab_exam_six_easy") {
                    questions = fullQuestions.filter(q => q.difficulty === "easy").slice(0, 6);
                } else if (mode === "six_hard") {
                    questions = fullQuestions.filter(q => q.difficulty === "hard").slice(0, 6);
                } else if (mode === "lab_exam_six_hard") {
                    const hard = fullQuestions.filter(q => q.difficulty === "hard");
                    const med = fullQuestions.filter(q => q.difficulty === "medium");
                    const combined = [...hard, ...med];
                    questions = (combined.length > 0 ? combined : fullQuestions).slice(0, 6);
                } else if (mode === "missed") {
                    const history = State.getCourseHistory(courseName);
                    const missedPool = allQuestions.filter(q => q?.id && history.questions[q.id]?.lastResult === "incorrect");
                    questions = shuffle(missedPool.length > 0 ? missedPool : allQuestions);
                } else if (mode === "unseen") {
                    const history = State.getCourseHistory(courseName);
                    const unseenPool = allQuestions.filter(q => q?.id && !history.questions[q.id]);
                    questions = shuffle(unseenPool.length > 0 ? unseenPool : allQuestions);
                } else if (mode === "exam") {
                    const pool = fullQuestions.filter(q => q.label === "exam");
                    questions = pool.length > 0 ? pool : fullQuestions;
                } else if (mode === "lab_exam") {
                    questions = fullQuestions;
                } else {
                    questions = fullQuestions;
                }
            }

            if (isTimedExamMode(mode, courseInfo, courseInfo?.data)) {
                State.currentExamEndTime = (state && state.examEndTime) ? state.examEndTime : (State.currentExamEndTime || Date.now() + 5 * 60 * 60 * 1000);
            }
        } else {
            // NEW QUIZ / RESTART: Filter and randomize questions
            const shuffle = (arr) => {
                const copy = [...arr];
                for (let i = copy.length - 1; i > 0; i--) {
                    const j = Math.floor(Math.random() * (i + 1));
                    [copy[i], copy[j]] = [copy[j], copy[i]];
                }
                return copy;
            };

            if (isFlexibleCourse(courseInfo, categoryName)) {
                if (state && state.questions) {
                    questions = state.questions;
                } else {
                    questions = shuffle(courseInfo ? (courseInfo.data || []) : []);
                }
            } else {
                const rawQuestions = courseInfo ? (courseInfo.data || []) : [];
                const hasPythonChallenges = rawQuestions.some(q => q.question_type === "python_code");
                const nonPythonQuestions = (hasPythonChallenges && mode !== "code_challenges")
                    ? rawQuestions.filter(q => q.question_type !== "python_code")
                    : rawQuestions;
                const allQuestions = filterForSubmodule(nonPythonQuestions, mode, courseInfo);
                
                if (state && state.selectedTopics && state.selectedTopics.length > 0) {
                    const filtered = allQuestions.filter(q => q.topics && q.topics.some(t => state.selectedTopics.includes(t)));
                    questions = shuffle(filtered);
                } else if (mode === "theory") {
                    questions = shuffle(allQuestions);
                } else if (mode === "code_challenges") {
                    const codePool = rawQuestions.filter(q => q.question_type === "python_code");
                    questions = codePool.length > 0 ? codePool : rawQuestions;
                } else if (mode === "practice" || mode === "lab_exam_practice") {
                    const practicePool = mode === "practice" ? allQuestions.filter(q => q.label === "practice") : allQuestions;
                    const pool = practicePool.length > 0 ? practicePool : allQuestions;
                    questions = shuffle(pool).slice(0, 10);
                } else if (mode === "six_easy" || mode === "lab_exam_six_easy") {
                    const easyPool = allQuestions.filter(q => q.difficulty === "easy");
                    const pool = easyPool.length > 0 ? easyPool : allQuestions;
                    questions = shuffle(pool).slice(0, 6);
                } else if (mode === "six_hard") {
                    const hardPool = allQuestions.filter(q => q.difficulty === "hard");
                    const pool = hardPool.length > 0 ? hardPool : allQuestions;
                    questions = shuffle(pool).slice(0, 6);
                } else if (mode === "lab_exam_six_hard") {
                    const hardPool = shuffle(allQuestions.filter(q => q.difficulty === "hard"));
                    const medPool = shuffle(allQuestions.filter(q => q.difficulty === "medium"));
                    const combined = [...hardPool, ...medPool];
                    questions = (combined.length > 0 ? combined : shuffle(allQuestions)).slice(0, 6);
                } else if (mode === "missed") {
                    const history = State.getCourseHistory(courseName);
                    const missedPool = allQuestions.filter(q => q?.id && history.questions[q.id]?.lastResult === "incorrect");
                    questions = shuffle(missedPool.length > 0 ? missedPool : allQuestions);
                } else if (mode === "unseen") {
                    const history = State.getCourseHistory(courseName);
                    const unseenPool = allQuestions.filter(q => q?.id && !history.questions[q.id]);
                    questions = shuffle(unseenPool.length > 0 ? unseenPool : allQuestions);
                } else if (mode === "exam") {
                    const examPool = allQuestions.filter(q => q.label === "exam");
                    const pool = examPool.length > 0 ? examPool : allQuestions;
                    questions = shuffle(pool);
                    State.currentExamEndTime = (state && state.examEndTime) ? state.examEndTime : (Date.now() + 5 * 60 * 60 * 1000);
                } else if (mode === "lab_exam") {
                    questions = shuffle(allQuestions);
                    State.currentExamEndTime = (state && state.examEndTime) ? state.examEndTime : (Date.now() + 5 * 60 * 60 * 1000);
                } else {
                    questions = shuffle(allQuestions);
                }
            }
        }

        if (questions.length === 0) {
            console.error("No questions found for course:", courseName, "mode:", mode);
            this.showMenu();
            return;
        }

        State.currentQuestionsList = questions;
        init_quiz(JSON.stringify(questions));

        if (state && state.selections && (state.questions && state.questions.length > 0)) {
            restore_quiz_state(state.index, state.selections, state.graded);
        }

        State.save();
        Renderer.renderQuiz();

        if (isTimedExamMode(mode, courseInfo, courseInfo?.data)) {
            this.startExamTimer();
        } else {
            const timerDiv = document.getElementById("exam-timer");
            if (timerDiv) timerDiv.style.display = "none";
            if (State.examTimerInterval) clearInterval(State.examTimerInterval);
        }

        if (categoryName) {
            this.syncHash(`#quiz/${encodeURIComponent(categoryName)}/${encodeURIComponent(courseName)}/${encodeURIComponent(mode)}`);
        }
    },

    startExamTimer() {
        const timerDiv = document.getElementById("exam-timer");
        if (!State.currentExamEndTime) {
            timerDiv.style.display = "none";
            return;
        }
        timerDiv.style.display = "block";
        
        if (State.examTimerInterval) clearInterval(State.examTimerInterval);
        
        const updateTimer = () => {
            const now = Date.now();
            const diff = State.currentExamEndTime - now;
            
            if (diff <= 0) {
                clearInterval(State.examTimerInterval);
                timerDiv.innerText = "00:00:00";
                if (!is_graded()) {
                    alert("Time is up! Submitting exam.");
                    Renderer.resolveNumericalAnswers();
                    grade_quiz();
                    if (!(State.currentSavedState && State.currentSavedState.statsUpdated)) {
                        const statsJson = get_topic_stats_json();
                        if (statsJson) {
                            State.updateCumulativeStats(State.currentCourse, JSON.parse(statsJson));
                        }
                        const incorrectSet = new Set(Array.from(get_incorrect_indices() || []));
                        const questionResults = (State.currentQuestionsList || [])
                            .map((q, idx) => (q && q.id ? { id: q.id, correct: !incorrectSet.has(idx) } : null))
                            .filter(Boolean);
                        State.recordQuizHistory(State.currentCourse, {
                            mode: State.currentMode,
                            score: get_score(),
                            total: get_total_questions(),
                            questionResults,
                        });
                        if (State.currentSavedState) State.currentSavedState.statsUpdated = true;
                    }
                    State.save();
                    Renderer.renderQuiz();
                }
                return;
            }
            
            const hours = Math.floor(diff / (1000 * 60 * 60));
            const minutes = Math.floor((diff % (1000 * 60 * 60)) / (1000 * 60));
            const seconds = Math.floor((diff % (1000 * 60)) / 1000);
            
            timerDiv.innerText = `${hours.toString().padStart(2, '0')}:${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
        };
        
        updateTimer();
        State.examTimerInterval = setInterval(updateTimer, 1000);
    },

    showCumulativeStatsView(courseName) {
        return Progress.showCourseDetail(courseName);
    },

    renderBiologyModeSelector(courseName) {
        import("./biology.js").then(m => m.Biology.renderSelector(courseName));
    },

    renderPhysicsModeSelector(courseName) {
        import("./physics.js").then(m => {
            m.Physics.renderModeSelection(courseName);
        });
    }
};
