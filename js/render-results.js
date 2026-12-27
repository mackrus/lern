import {
    get_current_question_index,
    get_alternative_html,
    get_alternative_raw,
    get_total_questions,
    get_selections_json,
    set_question_index,
    get_score,
    get_topic_stats_json,
    get_incorrect_indices,
    get_question_html_by_index,
    get_explanation_html_by_index,
} from "../pkg/lern.js";
import { State } from "./state.js";
import { UI, translate } from "./ui.js";
import { typstWasm } from "./typst-renderer.js";
import { isNumericalQuestion, cleanTypstMath, evaluateMath } from "./math-evaluator.js";
import { PythonIDE } from "./python-ide.js";
import { escapeHtml } from "./html.js";

export function createResultsRenderer(diffStrings, evaluateTextAnswer) {
    return {
        renderFinalResults() {
            const finalResults = document.getElementById("final-results");
            const score = get_score();
            const total = get_total_questions();
            const percentage = Math.round((score / total) * 100);

            finalResults.style.display = "block";
            document.getElementById("score-container").style.display = "block";
            
            const resultsHeader = finalResults.querySelector("h2");
            if (resultsHeader) resultsHeader.innerText = translate("quiz_results");

            document.getElementById("final-score").innerText = translate("scored_out_of")
                .replace("{score}", score)
                .replace("{total}", total);
            
            let rankKey = "rank_review";
            if (percentage === 100) rankKey = "rank_perfect";
            else if (percentage >= 90) rankKey = "rank_excellent";
            else if (percentage >= 80) rankKey = "rank_great";
            else if (percentage >= 70) rankKey = "rank_good";
            else if (percentage >= 50) rankKey = "rank_practice";
            const rankName = translate(rankKey);
            document.getElementById("percentage-score").innerText = `${percentage}% - ${rankName}`;

            const restartBtn = document.getElementById("restart-btn");
            if (restartBtn) {
                restartBtn.innerText = translate("back_to_menu_btn");
                restartBtn.onclick = () => {
                    if (State.currentCourse) {
                        State.clear(State.currentCourse);
                    }
                    import("./navigation.js").then(m => m.Navigation.showMenu());
                };
            }

            const topicStatsHeader = document.querySelector("#topic-stats h3");
            if (topicStatsHeader) topicStatsHeader.innerText = translate("topic_analysis");

            this.renderTopicStats(percentage);
            this.renderAnswerBreakdown();
            this.renderIncorrectReview();
            
            window.scrollTo({ top: 0, behavior: 'smooth' });
        },

        renderTopicStats(percentage) {
            const statsJson = get_topic_stats_json();
            const topicStats = statsJson ? JSON.parse(statsJson) : [];
            const statsList = document.getElementById("topic-stats-list");
            statsList.innerHTML = "";
            
            const strengths = [];
            const weaknesses = [];

            topicStats.forEach(stat => {
                const p = Math.round((stat.correct / stat.total) * 100);
                if (p >= 80) strengths.push(stat.topic);
                else if (p < 50) weaknesses.push(stat.topic);

                const row = document.createElement("div");
                row.className = "stat-row";
                row.innerHTML = `
                    <div class="stat-header">
                        <span>${escapeHtml(stat.topic)}</span>
                        <span>${stat.correct}/${stat.total} (${p}%)</span>
                    </div>
                    <div class="stat-bar-bg"><div class="stat-bar-fill" style="width: 0%"></div></div>
                `;
                statsList.appendChild(row);
                setTimeout(() => row.querySelector(".stat-bar-fill").style.width = `${p}%`, 100);
            });

            this.renderRecommendations(topicStats, strengths, weaknesses, percentage);
        },

        renderRecommendations(topicStats, strengths, weaknesses, percentage) {
            const recContainer = document.getElementById("recommendations");
            const recList = document.getElementById("recommendations-list");
            recList.innerHTML = "";
            
            if (topicStats.length === 0) {
                recContainer.style.display = "none";
                return;
            }

            recContainer.style.display = "block";
            const recHeader = recContainer.querySelector("h3");
            if (recHeader) recHeader.innerText = translate("next_steps");

            if (weaknesses.length > 0) {
                const p = document.createElement("p");
                p.innerHTML = translate("focus_needed").replace("{topics}", weaknesses.map(escapeHtml).join(", "));
                recList.appendChild(p);

                const btnContainer = document.createElement("div");
                btnContainer.style.marginTop = "1.5rem";
                btnContainer.style.display = "flex";
                btnContainer.style.gap = "1rem";

                const practiceBtn = document.createElement("button");
                practiceBtn.className = "alternative";
                practiceBtn.innerText = translate("practice_weak");
                practiceBtn.onclick = () => this.restartPractice(weaknesses);
                
                btnContainer.appendChild(practiceBtn);
                recList.appendChild(btnContainer);
            } else if (strengths.length === topicStats.length && percentage >= 90) {
                const p = document.createElement("p");
                p.innerHTML = translate("mastered_all");
                recList.appendChild(p);
            }
        },

        renderAnswerBreakdown() {
            const breakdown = document.getElementById("answer-breakdown");
            const heading = document.getElementById("answer-breakdown-heading");
            if (!breakdown) return;

            if (heading) heading.innerText = translate("answer_breakdown");
            const incorrect = new Set(get_incorrect_indices());
            const total = get_total_questions();
            breakdown.innerHTML = "";

            for (let index = 0; index < total; index++) {
                const isCorrect = !incorrect.has(index);
                const item = document.createElement("div");
                item.className = `answer-breakdown-item ${isCorrect ? "correct" : "incorrect"}`;
                item.innerHTML = `
                    <strong>${translate("question_num").replace("{num}", index + 1)}</strong>
                    <span class="answer-breakdown-status">${isCorrect ? "✓ " : "✗ "}${translate(isCorrect ? "answered_correctly" : "answered_incorrectly")}</span>
                `;
                breakdown.appendChild(item);
            }
        },

        async restartPractice(weaknesses) {
            const { State: AppState } = await import("./state.js");
            const { Navigation } = await import("./navigation.js");
            
            const course = AppState.currentCourse;
            if (course) {
                AppState.clear(course);
            }

            if (AppState.currentMode === "biology_custom" && AppState.currentSavedState && AppState.currentSavedState.bioParams) {
                const { qAttr, aAttr, limit, isTextInput } = AppState.currentSavedState.bioParams;
                const { Biology } = await import("./biology.js");

                Biology.startQuiz(qAttr, aAttr, limit, isTextInput, course === "Växtkännedom (Svenska)");
            } else {
                Navigation.startQuiz(course, "topic", { selectedTopics: weaknesses });
            }
        },

        renderIncorrectReview() {
            const incorrectIndices = get_incorrect_indices();
            const incorrectReview = document.getElementById("incorrect-review");
            const incorrectList = document.getElementById("incorrect-list");

            if (incorrectIndices.length === 0) {
                incorrectReview.style.display = "none";
                return;
            }

            const isSe = State.currentCourse === "Växtkännedom (Svenska)";
            const incorrectHeader = incorrectReview.querySelector("h3");
            if (incorrectHeader) incorrectHeader.innerText = translate("review_incorrect");

            const selectionsJson = get_selections_json();
            const selections = selectionsJson ? JSON.parse(selectionsJson) : [];
            const savedIndex = get_current_question_index();

            incorrectReview.style.display = "block";
            incorrectList.innerHTML = "";
            if (this._reviewObserver) {
                this._reviewObserver.disconnect();
                this._reviewObserver = null;
            }
            const useObserver = typeof IntersectionObserver !== "undefined";
            const observer = useObserver
                ? new IntersectionObserver((entries, obs) => {
                    entries.forEach(entry => {
                        if (!entry.isIntersecting) return;
                        obs.unobserve(entry.target);
                        if (typeof entry.target._renderReviewCard === "function") {
                            entry.target._renderReviewCard();
                        }
                    });
                }, { rootMargin: "300px" })
                : null;
            if (observer) this._reviewObserver = observer;
            const fallbackQueue = [];

            incorrectIndices.forEach(idx => {
                const item = document.createElement("div");
                item.className = "incorrect-item";
                item.style.marginBottom = "2rem";
                item.style.padding = "2rem";
                item.style.border = "1px solid var(--border-color)";
                item.style.background = "var(--surface-color)";
                
                const qHtml = get_question_html_by_index(idx);
                const eHtml = get_explanation_html_by_index(idx);
                const question = State.currentQuestionsList[idx];
                const sel = selections[idx];
                let selectedAlternativeRaw = null;

                let userAnswerHtml = "";
                if (question && PythonIDE.isPythonQuestion(question)) {
                    const testRes = State.pythonTestResults && State.pythonTestResults[question.id];
                    if (testRes) {
                        const summaryStr = testRes.error
                            ? `Execution error: ${testRes.error}`
                            : `Passed ${testRes.passed_count} / ${testRes.total_count} unit tests`;
                        userAnswerHtml = `<strong class="answer-incorrect">${escapeHtml(summaryStr)}</strong>`;
                    } else {
                        userAnswerHtml = `<span class="answer-missing">${translate("no_answer_given")}</span>`;
                    }
                } else if (sel === null || sel === undefined) {
                    userAnswerHtml = `<span class="answer-missing">${translate("no_answer_given")}</span>`;
                } else if (question && question.is_text_input) {
                    const expected = question.expected_answer || "";
                    const score = evaluateTextAnswer(sel, expected);
                    const isPartial = score === 0.5;
                    const diffs = diffStrings(sel, expected);
                    
                    if (isPartial) {
                        const statusText = isSe ? " (Stavarfel - 0.5p)" : " (Misspelled - 0.5p)";
                        userAnswerHtml = `<strong class="answer-partial">${diffs.userHtml}</strong> <span style="font-size:0.85rem; opacity:0.7;">${statusText}</span><br><span class="label">${translate("correct_spelling")}</span> <strong class="answer-correct">${diffs.correctHtml}</strong>`;
                    } else {
                        userAnswerHtml = `<strong class="answer-incorrect">${diffs.userHtml}</strong><br><span class="label">${translate("correct_answer")}</span> <strong class="answer-correct">${diffs.correctHtml}</strong>`;
                    }
                } else if (question && isNumericalQuestion(question)) {
                    const typed = (State.numericalInputs && State.numericalInputs[question.id]) || (sel !== null && sel !== undefined && !String(sel).startsWith("999999") ? String(sel) : "");
                    const correctAlt = question.alternatives ? question.alternatives.find(a => a.is_correct) : null;
                    const correctClean = correctAlt ? cleanTypstMath(correctAlt.content_raw) : "";
                    const correctVal = correctAlt ? evaluateMath(correctAlt.content_raw) : null;
                    const userVal = typed ? evaluateMath(typed) : null;

                    const userValStr = userVal ? `(= ${userVal.format()})` : "";
                    const correctValStr = correctVal ? correctVal.format() : correctClean;

                    if (!typed.trim()) {
                        userAnswerHtml = `<span class="answer-missing">${translate("no_answer_given")}</span><br><span class="label">${translate("correct_answer")}</span> <strong class="answer-correct">${escapeHtml(correctValStr)}</strong> <span style="opacity: 0.85;">(${escapeHtml(correctClean)})</span>`;
                    } else {
                        userAnswerHtml = `<strong class="answer-incorrect">${escapeHtml(typed)}</strong> ${escapeHtml(userValStr)}<br><span class="label">${translate("correct_answer")}</span> <strong class="answer-correct">${escapeHtml(correctValStr)}</strong> <span style="opacity: 0.85;">(${escapeHtml(correctClean)})</span>`;
                    }
                } else {
                    set_question_index(idx);
                    const selIdx = parseInt(sel, 10);
                    selectedAlternativeRaw = get_alternative_raw(selIdx);
                    const altHtml = get_alternative_html(selIdx);
                    if (selectedAlternativeRaw) {
                        userAnswerHtml = `<strong class="answer-incorrect">Rendering…</strong>`;
                    } else if (altHtml) {
                        if (altHtml.includes("<img")) {
                            const wrapper = document.createElement("div");
                            wrapper.innerHTML = altHtml;
                            const img = wrapper.querySelector("img");
                            if (img) {
                                img.style.maxWidth = "120px";
                                img.style.height = "auto";
                                img.style.display = "inline-block";
                                img.style.verticalAlign = "middle";
                            }
                            userAnswerHtml = wrapper.innerHTML;
                        } else {
                            userAnswerHtml = `<strong class="answer-incorrect">${altHtml}</strong>`;
                        }
                    } else {
                        userAnswerHtml = `<span class="answer-missing">Invalid selection</span>`;
                    }
                }

                const noExplanation = isSe ? "Ingen förklaring tillgänglig." : "No explanation available.";

                item.innerHTML = `
                    <div style="font-weight: bold; margin-bottom: 1rem; border-bottom: 1px solid var(--border-color); padding-bottom: 0.5rem;">${translate("question_num").replace("{num}", idx + 1)}</div>
                    <div class="review-question" style="margin-bottom: 1.5rem;">${question?.question_raw ? "Rendering…" : (qHtml || "Question unavailable")}</div>
                    <div class="user-answer-summary" style="margin-bottom: 1.5rem;">
                        <div><span class="label">${translate("your_answer")}</span> <span class="review-user-answer">${userAnswerHtml}</span></div>
                    </div>
                    <div style="background: var(--prereq-bg); padding: 1.5rem; border-left: 3px solid var(--text-color);">
                        <strong>${translate("explanation")}</strong><br><div class="review-explanation">${question?.explanation_raw ? "Rendering…" : (eHtml || noExplanation)}</div>
                    </div>
                `;
                incorrectList.appendChild(item);

                let rendered = false;
                const renderCard = async () => {
                    if (rendered) return;
                    rendered = true;
                    const reviewQuestion = item.querySelector(".review-question");
                    if (reviewQuestion && question?.question_raw) {
                        try {
                            const result = await typstWasm.compile(question.question_raw, "question");
                            if (result?.svg) {
                                reviewQuestion.innerHTML = result.svg;
                                UI.fixSvgs();
                            } else {
                                reviewQuestion.innerText = "Rendering unavailable";
                            }
                        } catch {
                            reviewQuestion.innerText = "Rendering unavailable";
                        }
                    }
                    const reviewExplanation = item.querySelector(".review-explanation");
                    if (reviewExplanation && question?.explanation_raw) {
                        try {
                            const result = await typstWasm.compile(question.explanation_raw, "study");
                            if (result?.svg) {
                                reviewExplanation.innerHTML = result.svg;
                                UI.fixSvgs();
                            } else {
                                reviewExplanation.innerText = "Rendering unavailable";
                            }
                        } catch {
                            reviewExplanation.innerText = "Rendering unavailable";
                        }
                    }
                    const reviewAnswer = item.querySelector(".review-user-answer");
                    if (reviewAnswer && selectedAlternativeRaw) {
                        try {
                            const result = await typstWasm.compile(selectedAlternativeRaw, "alternative");
                            if (result?.svg) {
                                reviewAnswer.innerHTML = `<strong class="answer-incorrect">${result.svg}</strong>`;
                                UI.fixSvgs();
                            } else {
                                reviewAnswer.innerText = "Rendering unavailable";
                            }
                        } catch {
                            reviewAnswer.innerText = "Rendering unavailable";
                        }
                    }
                };

                if (observer) {
                    item._renderReviewCard = renderCard;
                    observer.observe(item);
                } else {
                    fallbackQueue.push(renderCard);
                }
            });

            if (fallbackQueue.length > 0) {
                const runNext = () => {
                    const fn = fallbackQueue.shift();
                    if (!fn) return;
                    Promise.resolve(fn()).finally(() => {
                        if (fallbackQueue.length > 0) setTimeout(runNext, 0);
                    });
                };
                setTimeout(runNext, 0);
            }

            set_question_index(savedIndex);
        },
    };
}
