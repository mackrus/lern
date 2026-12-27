import { 
    get_selections_json,
    is_graded,
    get_current_question_index,
    get_total_questions,
    get_score,
    get_topic_stats_json,
    get_incorrect_indices,
} from "../pkg/lern.js";
import { 
    saveCourseStateDb, 
    loadCourseStateDb, 
    deleteCourseStateDb 
} from "./db.js";

export function safeLocalStorageSet(key, value) {
    try {
        localStorage.setItem(key, value);
        return true;
    } catch (err) {
        const isQuota = 
            (typeof DOMException !== "undefined" && err instanceof DOMException &&
             (err.name === "QuotaExceededError" || err.name === "NS_ERROR_DOM_QUOTA_REACHED" || err.code === 22 || err.code === 1014)) ||
            (err && (err.name === "QuotaExceededError" || err.name === "NS_ERROR_DOM_QUOTA_REACHED"));
        if (isQuota) {
            console.warn(`[Storage] localStorage quota exceeded writing ${key}. Preserving state in IndexedDB.`);
            return false;
        }
        console.error(`[Storage] Failed to write key ${key} to localStorage:`, err);
        return false;
    }
}

export const State = {
    coursesData: null,
    currentCategory: null,
    currentCourse: null,
    currentMode: null,
    currentExamEndTime: null,
    examTimerInterval: null,
    currentSavedState: null,
    currentQuestionsList: null,
    currentBioParams: null,
    currentSelectedTopics: null,
    numericalInputs: {},
    pythonInputs: {},
    pythonTestResults: {},

    async loadCourseData(categoryName, courseName) {
        if (!this.coursesData || !courseName) return null;
        let cat = categoryName;
        let info = cat ? this.coursesData[cat]?.[courseName] : null;
        if (!info) {
            for (const c in this.coursesData) {
                if (this.coursesData[c]?.[courseName]) {
                    cat = c;
                    info = this.coursesData[c][courseName];
                    break;
                }
            }
        }
        if (!info) return null;
        if (Array.isArray(info.data)) return info;
        if (!info.course_file) return info;

        const res = await fetch(`./${info.course_file}`);
        if (!res.ok) throw new Error(`Failed to load course data (${res.status}): ${info.course_file}`);
        const fullCourse = await res.json();
        this.coursesData[cat][courseName] = { ...info, ...fullCourse };
        return this.coursesData[cat][courseName];
    },

    save() {
        if (!this.currentCourse) return;
        const selections = get_selections_json();
        if (!selections) return;

        const prereqDiv = document.getElementById("prerequisites");
        const toggleAltBtn = document.getElementById("toggle-alt-btn");

        const state = {
            category: this.currentCategory,
            mode: this.currentMode,
            index: get_current_question_index(),
            selections: selections,
            graded: is_graded(),
            showPrereqs: prereqDiv && prereqDiv.style.display === "block",
            showAlts: toggleAltBtn && toggleAltBtn.dataset.state === "shown",
            selectedTopics: this.currentSelectedTopics || (this.currentSavedState ? this.currentSavedState.selectedTopics : null),
            questions: this.currentQuestionsList
                ? (this.currentCategory === "Biology" 
                    ? this.currentQuestionsList.map(q => (q.plantIndex !== undefined ? q.plantIndex : q.id)) 
                    : this.currentQuestionsList.map(q => q.id))
                : null,
            statsUpdated: this.currentSavedState ? this.currentSavedState.statsUpdated : false,
            bioParams: this.currentBioParams || (this.currentSavedState ? this.currentSavedState.bioParams : null),
            examEndTime: this.currentExamEndTime || (this.currentSavedState ? this.currentSavedState.examEndTime : null),
            numericalInputs: this.numericalInputs || {},
            pythonInputs: this.pythonInputs || {},
            pythonTestResults: this.pythonTestResults || {}
        };
        this.currentSavedState = state;
        safeLocalStorageSet(`lern_progress_${this.currentCourse}`, JSON.stringify(state));
        saveCourseStateDb(this.currentCourse, state);
    },

    load(courseName) {
        const data = localStorage.getItem(`lern_progress_${courseName}`);
        if (!data) return null;
        try {
            return JSON.parse(data);
        } catch (e) {
            console.error("Failed to parse progress state", e);
            return null;
        }
    },

    async loadAsync(courseName) {
        const syncState = this.load(courseName);
        if (syncState) return syncState;
        return await loadCourseStateDb(courseName);
    },

    clear(courseName) {
        this.numericalInputs = {};
        this.pythonInputs = {};
        this.pythonTestResults = {};
        this.currentSavedState = null;
        this.currentBioParams = null;
        this.currentSelectedTopics = null;
        this.currentExamEndTime = null;
        localStorage.removeItem(`lern_progress_${courseName}`);
        deleteCourseStateDb(courseName);
    },

    setLastCourse(courseName) {
        safeLocalStorageSet("lern_last_course", courseName);
    },

    getLastCourse() {
        return localStorage.getItem("lern_last_course");
    },

    updateCumulativeStats(courseName, sessionStats) {
        if (!courseName || !sessionStats) return;
        const key = `lern_cumulative_stats_${courseName}`;
        let cumulative = {};
        const stored = localStorage.getItem(key);
        if (stored) {
            try {
                const parsed = JSON.parse(stored);
                if (parsed && typeof parsed === "object") cumulative = parsed;
            } catch (e) {
                console.warn(`[Storage] Corrupt cumulative stats for ${courseName}, resetting:`, e);
                cumulative = {};
            }
        }

        const now = Date.now();
        sessionStats.forEach(stat => {
            if (!cumulative[stat.topic]) {
                cumulative[stat.topic] = { correct: 0, total: 0, lastPracticed: now };
            }
            cumulative[stat.topic].correct += stat.correct;
            cumulative[stat.topic].total += stat.total;
            cumulative[stat.topic].lastPracticed = now;
        });

        safeLocalStorageSet(key, JSON.stringify(cumulative));
    },

    getCumulativeStats(courseName) {
        const key = `lern_cumulative_stats_${courseName}`;
        const stored = localStorage.getItem(key);
        if (!stored) return null;
        try {
            return JSON.parse(stored);
        } catch (e) {
            console.warn(`[Storage] Failed to parse cumulative stats for ${courseName}:`, e);
            return null;
        }
    },

    recordQuizHistory(courseName, { mode = "practice", score = 0, total = 0, questionResults = [] } = {}) {
        if (!courseName) return;
        const key = `lern_history_${courseName}`;
        const history = this.getCourseHistory(courseName);
        const now = Date.now();

        if (Array.isArray(questionResults)) {
            questionResults.forEach(res => {
                if (!res || !res.id) return;
                const prev = history.questions[res.id] || { attempts: 0, correct: 0, lastResult: "incorrect", lastSeen: now };
                history.questions[res.id] = {
                    attempts: (prev.attempts || 0) + 1,
                    correct: (prev.correct || 0) + (res.correct ? 1 : 0),
                    lastResult: res.correct ? "correct" : "incorrect",
                    lastSeen: now,
                };
            });
        }

        if (total > 0) {
            const pct = Math.round((score / total) * 100);
            history.sessions.push({ ts: now, mode: mode || "practice", score, total, pct });
            if (history.sessions.length > 20) {
                history.sessions = history.sessions.slice(-20);
            }
        }

        safeLocalStorageSet(key, JSON.stringify(history));
    },

    getCourseHistory(courseName) {
        const empty = { questions: {}, sessions: [] };
        if (!courseName) return empty;
        const key = `lern_history_${courseName}`;
        const stored = localStorage.getItem(key);
        if (!stored) return empty;
        try {
            const parsed = JSON.parse(stored);
            if (!parsed || typeof parsed !== "object") return empty;
            return {
                questions: (parsed.questions && typeof parsed.questions === "object") ? parsed.questions : {},
                sessions: Array.isArray(parsed.sessions) ? parsed.sessions : [],
            };
        } catch (e) {
            console.warn(`[Storage] Failed to parse course history for ${courseName}:`, e);
            return empty;
        }
    },

    resetCourseHistory(courseName) {
        if (!courseName) return;
        localStorage.removeItem(`lern_history_${courseName}`);
    },

    resetCumulativeStats(courseName) {
        localStorage.removeItem(`lern_cumulative_stats_${courseName}`);
        this.resetCourseHistory(courseName);
    },

    migrateAndCleanup() {
        const currentCourses = new Set();
        if (this.coursesData) {
            for (const cat in this.coursesData) {
                for (const courseName in this.coursesData[cat]) {
                    currentCourses.add(courseName);
                }
            }
        }

        const keysToRemove = [];
        for (let i = 0; i < localStorage.length; i++) {
            const key = localStorage.key(i);
            if (!key) continue;

            if (key.startsWith("lern_progress_")) {
                const courseName = key.replace("lern_progress_", "");
                if (!currentCourses.has(courseName)) {
                    keysToRemove.push(key);
                    continue;
                }
                
                try {
                    const data = localStorage.getItem(key);
                    if (data) {
                        const state = JSON.parse(data);
                        let modified = false;
                        
                        if (state.category === "Biology" && state.questions && state.questions.length > 0 && typeof state.questions[0] === "object") {
                            console.log(`Migrating bulky biology progress for ${courseName}...`);
                            state.questions = state.questions.map(q => {
                                if (q && typeof q === "object") {
                                    if (q.plantIndex !== undefined) return q.plantIndex;
                                    
                                    const match = q.id && q.id.match(/^plant_(\d+)_/);
                                    if (match) {
                                        return parseInt(match[1]);
                                    }
                                    
                                    const plantLabel = q.topics && q.topics[0];
                                    if (plantLabel) {
                                        const latinNameMatch = plantLabel.match(/\(([^)]+)\)/);
                                        if (latinNameMatch) {
                                            const latinName = latinNameMatch[1];
                                            const courseData = this.coursesData["Biology"]?.[courseName]?.data || [];
                                            const idx = courseData.findIndex(p => p.latin_name === latinName);
                                            if (idx !== -1) return idx;
                                        }
                                    }
                                }
                                return null;
                            }).filter(val => val !== null);
                            modified = true;
                        }
                        
                        if (state.category !== "Biology" && state.questions && state.questions.length > 0 && typeof state.questions[0] === "object") {
                            console.log(`Migrating bulky physics progress for ${courseName}...`);
                            state.questions = state.questions.map(q => q && q.id).filter(Boolean);
                            modified = true;
                        }

                        if (modified) {
                            safeLocalStorageSet(key, JSON.stringify(state));
                        }
                    }
                } catch (e) {
                    console.error(`Failed to migrate progress key ${key}:`, e);
                    keysToRemove.push(key);
                }
            }
            else if (key.startsWith("lern_cumulative_stats_")) {
                const courseName = key.replace("lern_cumulative_stats_", "");
                if (!currentCourses.has(courseName)) {
                    keysToRemove.push(key);
                }
            }
            else if (key.startsWith("lern_history_")) {
                const courseName = key.replace("lern_history_", "");
                if (!currentCourses.has(courseName)) {
                    keysToRemove.push(key);
                }
            }
        }

        keysToRemove.forEach(key => {
            console.log(`Purging stale/orphaned key: ${key}`);
            localStorage.removeItem(key);
        });
    }
};
