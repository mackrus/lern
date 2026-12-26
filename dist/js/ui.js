import { State } from "./state.js";
import { ThemeManager } from "./theme.js";
import { getDbPayloadSize } from "./db.js";

export function attachTwoStepConfirm(button, { confirmLabel = "Confirm?", onConfirm, timeoutMs = 3500 } = {}) {
    if (!button) return;
    let armed = false;
    let timer = null;
    const originalText = button.innerText;

    const reset = () => {
        armed = false;
        if (timer) {
            clearTimeout(timer);
            timer = null;
        }
        button.classList?.remove("confirm-armed");
        button.innerText = originalText;
    };

    button.onclick = (e) => {
        if (e?.stopPropagation) e.stopPropagation();
        if (!armed) {
            armed = true;
            button.classList?.add("confirm-armed");
            button.innerText = confirmLabel;
            timer = setTimeout(reset, timeoutMs);
            return;
        }
        reset();
        if (typeof onConfirm === "function") onConfirm(e);
    };
}

export function translate(key, isSwedish) {
    if (isSwedish === undefined) {
        isSwedish = State.currentCourse === "Växtkännedom (Svenska)";
    }
    const swedish = {
        "back_to_menu": "← Tillbaka till menyn",
        "prev_question": "← Föregående",
        "next_question": "Nästa fråga →",
        "grade_quiz": "Rätta provet",
        "show_alts": "Visa",
        "hide_alts": "Dölj",
        "show_prereqs": "Visa förkunskaper",
        "hide_prereqs": "Dölj förkunskaper",
        "show_study_guide": "Visa studiehjälp",
        "hide_study_guide": "Dölj studiehjälp",
        "tab_prerequisites": "Förkunskaper",
        "tab_formulae": "Formelsamling",
        "tab_solution_steps": "Lösningssteg",
        "tab_references": "Referenser",
        "copy_prompt": "Kopiera som prompt",
        "copied": "Kopierad!",
        "ask_ai": "Fråga AI ▾",
        "ask_ai_opened": "Öppnade {provider}",
        "ask_ai_copied_paste": "Kopierad! Klistra in i {provider}",
        "ask_ai_prefill_hint": "förifylls",
        "ask_ai_paste_hint": "kopierar + öppnar",
        "read_about_this": "Var kan jag läsa om detta?",
        "quiz_results": "Resultat",
        "scored_out_of": "Du fick {score} av {total} poäng",
        "rank_perfect": "Perfekt!",
        "rank_excellent": "Utmärkt!",
        "rank_great": "Bra jobbat!",
        "rank_good": "Bra!",
        "rank_practice": "Fortsätt öva!",
        "rank_review": "Behöver repeteras",
        "topic_analysis": "Ämnesanalys:",
        "next_steps": "Nästa steg:",
        "focus_needed": "Fokus behövs: Du bör lägga mer tid på <strong>{topics}</strong>.",
        "practice_weak": "Öva på svaga områden",
        "mastered_all": "Enastående! Du bemästrar alla valda ämnen. Redo för nästa utmaning?",
        "review_incorrect": "Granska felaktiga svar:",
        "answer_breakdown": "Svarssammanställning:",
        "answered_correctly": "Rätt",
        "answered_incorrectly": "Fel",
        "question_num": "Fråga {num}:",
        "your_answer": "Ditt svar:",
        "correct_answer": "Rätt svar:",
        "correct_spelling": "Rätt stavning:",
        "no_answer_given": "Inget svar angivet",
        "explanation": "Förklaring:",
        "back_to_menu_btn": "Tillbaka till menyn",
        "your_answer_header": "Ditt svar",
        "overall_progress": "Övergripande framsteg",
        "reset_all_stats": "Nollställ all statistik för denna kurs",
        "confirm_reset_stats": "Nollställ ALL statistik för {course}?",
        "confirm_reset_progress": "Nollställ framsteg för {course}?",
        "in_progress": " (Pågår)"
    };
    const english = {
        "back_to_menu": "← Back to Menu",
        "prev_question": "← Previous",
        "next_question": "Next Question →",
        "grade_quiz": "Grade Quiz",
        "show_alts": "Show",
        "hide_alts": "Hide",
        "show_prereqs": "Show Prerequisites",
        "hide_prereqs": "Hide Prerequisites",
        "show_study_guide": "Show Study Guide",
        "hide_study_guide": "Hide Study Guide",
        "tab_prerequisites": "Prerequisites",
        "tab_formulae": "Formulae",
        "tab_solution_steps": "Solution Steps",
        "tab_references": "References",
        "copy_prompt": "Copy as Prompt",
        "copied": "Copied!",
        "ask_ai": "Ask AI ▾",
        "ask_ai_opened": "Opened {provider}",
        "ask_ai_copied_paste": "Copied! Paste in {provider}",
        "ask_ai_prefill_hint": "prefills",
        "ask_ai_paste_hint": "copies + opens",
        "read_about_this": "Where do i read about this?",
        "quiz_results": "Quiz Results",
        "scored_out_of": "You scored {score} out of {total}",
        "rank_perfect": "Perfect!",
        "rank_excellent": "Excellent!",
        "rank_great": "Great Job!",
        "rank_good": "Good!",
        "rank_practice": "Keep Practicing!",
        "rank_review": "Needs Review",
        "topic_analysis": "Topic Analysis:",
        "next_steps": "Next Steps:",
        "focus_needed": "Focus needed: You should spend more time on <strong>{topics}</strong>.",
        "practice_weak": "Practice Weak Areas",
        "mastered_all": "Outstanding! You have mastered all selected topics. Ready for the next challenge?",
        "review_incorrect": "Review Incorrect Answers:",
        "answer_breakdown": "Answer Breakdown:",
        "answered_correctly": "Correct",
        "answered_incorrectly": "Incorrect",
        "question_num": "Question {num}:",
        "your_answer": "Your answer:",
        "correct_answer": "Correct answer:",
        "correct_spelling": "Correct spelling:",
        "no_answer_given": "No answer given",
        "explanation": "Explanation:",
        "back_to_menu_btn": "Back to Menu",
        "your_answer_header": "Your Answer",
        "overall_progress": "Overall Progress",
        "reset_all_stats": "Reset All Stats for this Course",
        "confirm_reset_stats": "Reset ALL stats for {course}?",
        "confirm_reset_progress": "Reset progress for {course}?",
        "in_progress": " (In Progress)"
    };
    const tMap = isSwedish ? swedish : english;
    return tMap[key] || key;
}

export const UI = {
    updateLoadingStatus(message) {
        const status = document.getElementById("loading-status");
        if (status) status.innerText = message;
    },

    hideLoading() {
        const overlay = document.getElementById("loading-overlay");
        if (overlay) {
            overlay.style.opacity = "0";
            setTimeout(() => {
                overlay.style.display = "none";
            }, 500);
        }
    },

    setupTheme() {
        ThemeManager.setupThemeToggle();
    },


    updateCourseTheme(courseName) {
        ThemeManager.syncWithCourse(courseName);
    },

    fixSvgs() {
        document.querySelectorAll("svg").forEach(svg => {
            const fullWidth = svg.closest("#question") || svg.closest("#incorrect-list") ||
                svg.closest("#explanation") || svg.closest("#prerequisites");
            if (fullWidth) {
                svg.removeAttribute("width");
                svg.removeAttribute("height");
                svg.style.width = "100%";
                svg.style.maxWidth = "750px";
                svg.style.height = "auto";
                svg.style.margin = "0 auto";
            } else {
                svg.style.maxWidth = "100%";
                svg.style.width = "";
                svg.style.height = "auto";
                svg.style.margin = "0";
            }
            svg.style.display = "block";
        });
    },

    getRank(percentage) {
        if (percentage === 100) return "Perfect!";
        if (percentage >= 90) return "Excellent!";
        if (percentage >= 80) return "Great Job!";
        if (percentage >= 70) return "Good!";
        if (percentage >= 50) return "Keep Practicing!";
        return "Needs Review";
    },

    async updateStorageUsage() {
        let total = 0;
        try {
            if (typeof localStorage !== "undefined" && localStorage) {
                for (let i = 0; i < localStorage.length; i++) {
                    const key = localStorage.key(i);
                    const value = localStorage.getItem(key);
                    if (key && value) {
                        total += (key.length + value.length) * 2;
                    }
                }
            }
        } catch (e) {
            console.warn("Failed to calculate localStorage usage", e);
        }

        try {
            const idbBytes = await getDbPayloadSize();
            total += idbBytes;
        } catch (e) {
            console.warn("Failed to calculate IndexedDB usage", e);
        }
        
        const usageSpan = document.getElementById("storage-usage");
        if (!usageSpan) return;

        if (total < 1024) {
            usageSpan.innerText = `Usage: ${total} bytes`;
        } else if (total < 1024 * 1024) {
            usageSpan.innerText = `Usage: ${(total / 1024).toFixed(1)} KB`;
        } else {
            usageSpan.innerText = `Usage: ${(total / (1024 * 1024)).toFixed(2)} MB`;
        }
    },

    startLernGlitch() {
        const lernSpans = document.querySelectorAll('.lern-anim');
        if (lernSpans.length === 0) return;
        
        const originalText = "lern";
        const symbols = "■▇▆▅▄▃▃▁▉▊▌▍▎▏";
        
        const triggerGlitch = () => {
            // Allow glitch in biology mode too, just with the new theme
            let cycles = 15;
            let currentCycle = 0;
            
            const glitchInterval = setInterval(() => {
                if (currentCycle >= cycles) {
                    clearInterval(glitchInterval);
                    lernSpans.forEach(span => span.innerText = originalText);
                    setTimeout(triggerGlitch, Math.random() * 4000 + 2000);
                    return;
                }
                
                let glitchedText = "";
                for (let i = 0; i < originalText.length; i++) {
                    if (Math.random() < 0.6) {
                        glitchedText += symbols[Math.floor(Math.random() * symbols.length)];
                    } else {
                        glitchedText += originalText[i];
                    }
                }
                lernSpans.forEach(span => span.innerText = glitchedText);
                currentCycle++;
            }, 50);
        }
        
        setTimeout(triggerGlitch, 1500);
    }
};
