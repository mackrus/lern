import init from "../pkg/lern.js";
import { State } from "./state.js";
import { UI, translate, attachTwoStepConfirm } from "./ui.js";
import { Navigation } from "./navigation.js";
import { Progress } from "./progress.js";
import { Renderer } from "./render.js";
import { Biology } from "./biology.js";
import { 
    grade_quiz, 
    next_question, 
    previous_question, 
    is_graded,
    get_current_question_raw,
    get_current_question_index,
    get_current_selection,
    get_alternatives_count,
    get_alternative_raw,
    get_alternative_html,
    get_topic_stats_json,
    get_score,
    get_total_questions,
    get_incorrect_indices
} from "../pkg/lern.js";
import { isNumericalQuestion } from "./math-evaluator.js";
import { buildTutorPrompt, AI_PROVIDERS, buildAiProviderUrl } from "./prompt.js";
import { clearDb } from "./db.js";
import { typstWasm } from "./typst-renderer.js";
import { PythonIDE } from "./python-ide.js";

// Global error handling
window.onerror = function(msg, url, line) {
    console.error("Global Error:", msg, "at", url, ":", line);
    UI.updateLoadingStatus("Error: " + msg);
    return false;
};

async function run() {
    try {
        UI.setupTheme();

        UI.updateLoadingStatus("Initializing WASM core...");
        await init({ module_or_path: "./pkg/lern_bg.wasm" });

        UI.updateLoadingStatus("Fetching course manifest...");
        let response = await fetch("./manifest.json");
        if (!response.ok) {
            response = await fetch("./questions.json");
        }
        if (!response.ok) throw new Error(`HTTP error! status: ${response.status}`);
        
        State.coursesData = await response.json();
        
        // Audit and migrate/clean up localStorage
        State.migrateAndCleanup();
        
        const lastCourse = State.getLastCourse();
        let lastCourseExists = false;
        let lastCategory = null;
        if (lastCourse) {
            for (const cat in State.coursesData) {
                if (State.coursesData[cat][lastCourse]) {
                    lastCourseExists = true;
                    lastCategory = cat;
                    break;
                }
            }
        }

        const hasRouteHash = typeof window !== "undefined"
            && window.location
            && window.location.hash
            && window.location.hash !== "#menu";
        if (hasRouteHash) {
            await Navigation.handleHashChange();
        } else if (lastCourseExists) {
            UI.updateCourseTheme(lastCategory);
            const state = await State.loadAsync(lastCourse);
            if (state) {
                await State.loadCourseData(lastCategory, lastCourse);
                Navigation.startQuiz(lastCourse, state.mode || "topic", state);
            } else {
                Navigation.showMenu();
            }
        } else {
            Navigation.showMenu();
        }
        
        UI.hideLoading();
        UI.startLernGlitch();
    } catch (err) {
        console.error("Critical error:", err);
        UI.updateLoadingStatus(`Error: ${err.message}`);
    }
}

// Attach global event listeners
function attachGlobalEventListeners() {
    Renderer.initFontSizeControls();

    const progressNavBtn = document.getElementById("progress-nav-btn");
    if (progressNavBtn) {
        progressNavBtn.onclick = () => {
            Progress.showOverview();
        };
    }

    const backToMenu = document.getElementById("back-to-menu");
    if (backToMenu) {
        backToMenu.onclick = () => {
            if (is_graded() && State.currentCourse) {
                State.clear(State.currentCourse);
            }
            Navigation.showMenu();
        };
    }
    
    const middleLernLogo = document.querySelector("#menu h1 .lern-anim");
    if (middleLernLogo) {
        middleLernLogo.style.cursor = "pointer";
        middleLernLogo.onclick = () => {
            if (is_graded() && State.currentCourse) {
                State.clear(State.currentCourse);
            }
            Navigation.showMenu();
        };
    }

    const gradeBtn = document.getElementById("grade-btn");
    if (gradeBtn) {
        gradeBtn.onclick = async (e) => {
            e.preventDefault();
            Renderer.resolveNumericalAnswers();
            await PythonIDE.resolveAllPythonAnswers();
            grade_quiz();
            
            // Update cumulative stats & history once per session (even if State.currentSavedState is null)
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
                State.save();
                if (State.currentSavedState) {
                    State.currentSavedState.statsUpdated = true;
                }
            }
            
            State.save();
            Renderer.renderQuiz();
        };
    }

    const nextBtn = document.getElementById("next-btn");
    if (nextBtn) {
        nextBtn.onclick = (e) => {
            e.preventDefault();
            Renderer.syncTextInput();
            next_question();
            State.save();
            Renderer.renderQuiz();
        };
    }

    const prevBtn = document.getElementById("prev-btn");
    if (prevBtn) {
        prevBtn.onclick = (e) => {
            e.preventDefault();
            Renderer.syncTextInput();
            previous_question();
            State.save();
            Renderer.renderQuiz();
        };
    }

    const purgeBtn = document.getElementById("purge-storage-btn");
    if (purgeBtn) {
        attachTwoStepConfirm(purgeBtn, {
            confirmLabel: "Click again to purge",
            onConfirm: async () => {
                typstWasm.cache.clear();
                await clearDb();
                const keysToRemove = [];
                for (let i = 0; i < localStorage.length; i++) {
                    const key = localStorage.key(i);
                    if (key && key.startsWith("lern_")) keysToRemove.push(key);
                }
                keysToRemove.forEach(k => localStorage.removeItem(k));
                State.currentSavedState = null;
                State.numericalInputs = {};
                State.pythonInputs = {};
                State.pythonTestResults = {};
                await UI.updateStorageUsage();
                Navigation.showMenu();
            },
        });
    }

    const buildCurrentTutorPrompt = () => {
        const isSe = State.currentCourse === "Växtkännedom (Svenska)";
        const currentIndex = typeof get_current_question_index === "function" ? get_current_question_index() : 0;
        const currentQuestion = (State.currentQuestionsList && State.currentQuestionsList[currentIndex]) || {
            question_raw: get_current_question_raw()
        };
        const courseName = State.currentCourse || (isSe ? "Biologi" : "Physics");

        const toggleAltBtn = document.getElementById("toggle-alt-btn");
        const showAlternatives = !!(toggleAltBtn && toggleAltBtn.dataset.state === "shown");

        // Collect WASM-shuffled alternatives
        const count = typeof get_alternatives_count === "function" ? get_alternatives_count() : 0;
        const displayedAlternatives = [];
        for (let i = 0; i < count; i++) {
            displayedAlternatives.push({
                content_raw: get_alternative_raw(i),
                content_html: get_alternative_html(i)
            });
        }

        // Detect user's current attempt if any
        let userAttempt = null;
        const sel = typeof get_current_selection === "function" ? get_current_selection() : null;
        if (PythonIDE.isPythonQuestion(currentQuestion)) {
            const editorCode = PythonIDE.getCurrentEditorCode(currentQuestion.id);
            const lastRes = PythonIDE.getLastOutput(currentQuestion.id);
            const attemptParts = [];
            if (editorCode && editorCode.trim() && editorCode.trim() !== (currentQuestion.starter_code || "").trim()) {
                attemptParts.push("```python\n" + editorCode.trim() + "\n```");
            }
            if (lastRes) {
                if (lastRes.error) {
                    attemptParts.push(`Last execution error: ${lastRes.error}`);
                } else {
                    attemptParts.push(`Test status: Passed ${lastRes.passed_count}/${lastRes.total_count} tests`);
                }
                if (lastRes.stdout && lastRes.stdout.trim()) {
                    attemptParts.push(`Stdout:\n${lastRes.stdout.trim()}`);
                }
            }
            userAttempt = attemptParts.length > 0 ? attemptParts.join("\n\n") : null;
        } else if (currentQuestion.is_text_input) {
            const inputEl = document.getElementById("answer-input");
            userAttempt = (inputEl && inputEl.value) || sel || null;
        } else if (isNumericalQuestion(currentQuestion)) {
            const numEl = document.getElementById("numerical-answer-input");
            userAttempt = (numEl && numEl.value) || (State.numericalInputs && State.numericalInputs[currentQuestion.id]) || null;
        } else if (showAlternatives && sel !== null && sel !== undefined && /^\d+$/.test(sel)) {
            const idx = parseInt(sel, 10);
            const labels = ["A", "B", "C", "D", "E", "F"];
            const chosen = displayedAlternatives[idx];
            if (chosen) {
                const text = chosen.content_raw || chosen.content_html || "";
                userAttempt = `Option ${labels[idx] || idx + 1}: ${text.trim()}`;
            }
        }

        const prompt = buildTutorPrompt({
            courseName,
            question: currentQuestion,
            isSe,
            showAlternatives,
            displayedAlternatives: displayedAlternatives.length > 0 ? displayedAlternatives : null,
            userAttempt
        });

        return { prompt, isSe };
    };

    const copyPromptBtn = document.getElementById("copy-prompt-btn");
    if (copyPromptBtn) {
        copyPromptBtn.onclick = async (e) => {
            e.preventDefault();
            const { prompt, isSe } = buildCurrentTutorPrompt();
            try {
                await navigator.clipboard.writeText(prompt);
                const btn = document.getElementById("copy-prompt-btn");
                const originalText = btn.innerText;
                btn.innerText = translate("copied", isSe);
                setTimeout(() => btn.innerText = originalText, 2000);
            } catch (err) {
                console.error("Failed to copy:", err);
            }
        };
    }

    const askAiBtn = document.getElementById("ask-ai-btn");
    const askAiMenu = document.getElementById("ask-ai-menu");
    const askAiDropdown = document.getElementById("ask-ai-dropdown");
    if (askAiBtn && askAiMenu && askAiDropdown) {
        let askAiStatusTimer = null;

        const closeAskAiMenu = () => {
            askAiMenu.hidden = true;
            askAiBtn.setAttribute("aria-expanded", "false");
        };

        const renderAskAiMenu = () => {
            const isSe = State.currentCourse === "Växtkännedom (Svenska)";
            askAiMenu.innerHTML = "";
            AI_PROVIDERS.forEach(provider => {
                const item = document.createElement("button");
                item.type = "button";
                item.className = "ask-ai-item";
                item.setAttribute("role", "menuitem");

                const nameSpan = document.createElement("span");
                nameSpan.textContent = provider.name;

                const hintSpan = document.createElement("span");
                hintSpan.className = "ask-ai-item-hint";
                hintSpan.textContent = translate(
                    provider.supportsQuery ? "ask_ai_prefill_hint" : "ask_ai_paste_hint",
                    isSe
                );

                item.appendChild(nameSpan);
                item.appendChild(hintSpan);

                item.onclick = (e) => {
                    e.preventDefault();
                    e.stopPropagation();
                    const { prompt, isSe: currentIsSe } = buildCurrentTutorPrompt();
                    const target = buildAiProviderUrl(provider.id, prompt);

                    if (navigator.clipboard && navigator.clipboard.writeText) {
                        navigator.clipboard.writeText(prompt).catch(err => {
                            console.warn("Clipboard write failed:", err);
                        });
                    }

                    if (target && target.url) {
                        window.open(target.url, "_blank", "noopener,noreferrer");
                    }

                    closeAskAiMenu();
                    if (askAiStatusTimer) clearTimeout(askAiStatusTimer);
                    const statusKey = (target && target.prefilled && !target.truncated)
                        ? "ask_ai_opened"
                        : "ask_ai_copied_paste";
                    askAiBtn.innerText = translate(statusKey, currentIsSe).replace("{provider}", provider.name);
                    askAiStatusTimer = setTimeout(() => {
                        askAiBtn.innerText = translate("ask_ai", currentIsSe);
                    }, 2500);
                };

                askAiMenu.appendChild(item);
            });
        };

        askAiBtn.onclick = (e) => {
            e.preventDefault();
            e.stopPropagation();
            const opening = askAiMenu.hidden;
            if (opening) {
                renderAskAiMenu();
                askAiMenu.hidden = false;
                askAiBtn.setAttribute("aria-expanded", "true");
            } else {
                closeAskAiMenu();
            }
        };

        document.addEventListener("click", (e) => {
            if (!askAiMenu.hidden && !askAiDropdown.contains(e.target)) {
                closeAskAiMenu();
            }
        });

        document.addEventListener("keydown", (e) => {
            if (e.key === "Escape" && !askAiMenu.hidden) {
                closeAskAiMenu();
                askAiBtn.focus();
            }
        });
    }

    const prereqBtn = document.getElementById("prereq-btn");
    if (prereqBtn) {
        prereqBtn.onclick = () => {
            const div = document.getElementById("prerequisites");
            div.style.display = div.style.display === "none" ? "block" : "none";
            State.save();
            Renderer.renderQuiz();
        };
    }

    const toggleAltBtn = document.getElementById("toggle-alt-btn");
    if (toggleAltBtn) {
        toggleAltBtn.onclick = (e) => {
            const btn = document.getElementById("toggle-alt-btn");
            btn.dataset.state = btn.dataset.state === "shown" ? "hidden" : "shown";
            State.save();
            Renderer.renderQuiz();
        };
    }
}

function startApp() {
    attachGlobalEventListeners();
    if (typeof window !== "undefined") {
        window.addEventListener("hashchange", () => Navigation.handleHashChange());
    }
    run();
}

if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", startApp);
} else {
    startApp();
}
