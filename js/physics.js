import { State } from "./state.js";
import { Navigation } from "./navigation.js";
import {
    findCourseInfo,
    getCourseSubmodules,
    getSubmoduleIds,
    isPythonCourse as checkIsPythonCourse,
} from "./course-meta.js";

export const Physics = {
    renderModeSelection(courseName) {
        document.getElementById("mode-selection").style.display = "block";
        document.getElementById("selected-course-title-mode").innerText = courseName;
        const backBtn = document.getElementById("back-to-courses-from-mode");
        backBtn.innerText = "← Back to Courses";
        backBtn.onclick = () => {
            Navigation.showCategoryCourses(State.currentCategory || "Physics");
        };

        const { courseInfo } = findCourseInfo(State.coursesData, courseName, State.currentCategory);
        const questions = courseInfo?.data || [];
        const submodules = getCourseSubmodules(courseInfo, questions);
        const submoduleIds = getSubmoduleIds(courseInfo, questions);
        const primarySubmodule = submodules[0] || null;
        const primarySubQuestions = primarySubmodule
            ? questions.filter(q => q.submodule === primarySubmodule.id)
            : [];
        const regularQuestions = questions.filter(q => !submoduleIds.has(q.submodule));
        const regularLabels = new Set(regularQuestions.map(q => q.label).filter(Boolean));
        const isPythonCourse = checkIsPythonCourse(courseInfo, courseName, questions);

        const sandboxBtn = document.getElementById("mode-sandbox");
        const theoryBtn = document.getElementById("mode-theory");
        const challengesBtn = document.getElementById("mode-code-challenges");
        const labExamBtn = document.getElementById("mode-lab-exam");
        const topicBtn = document.getElementById("mode-topic");
        const sixEasyBtn = document.getElementById("mode-six-easy");
        const sixHardBtn = document.getElementById("mode-six-hard");
        const practiceBtn = document.getElementById("mode-practice");
        const examBtn = document.getElementById("mode-exam");

        const setBtnVisible = (btn, visible) => {
            if (!btn) return;
            btn.hidden = !visible;
            btn.style.display = visible ? "" : "none";
        };

        if (isPythonCourse) {
            if (sandboxBtn) {
                setBtnVisible(sandboxBtn, true);
                sandboxBtn.onclick = () => {
                    import("./python-ide.js").then(m => m.PythonIDE.showSandbox(courseName));
                };
            }
            if (theoryBtn) {
                setBtnVisible(theoryBtn, true);
                theoryBtn.onclick = () => {
                    this.renderTheorySubModes(courseName);
                };
            }
            if (challengesBtn) {
                setBtnVisible(challengesBtn, true);
                challengesBtn.onclick = () => {
                    const saved = State.load(courseName);
                    if (saved && !saved.graded && saved.mode === "code_challenges") {
                        Navigation.startQuiz(courseName, "code_challenges", saved);
                    } else {
                        Navigation.startQuiz(courseName, "code_challenges");
                    }
                };
            }
            [labExamBtn, topicBtn, sixEasyBtn, sixHardBtn, practiceBtn, examBtn].forEach(btn => {
                setBtnVisible(btn, false);
            });
            return;
        }

        [sandboxBtn, theoryBtn, challengesBtn].forEach(btn => {
            setBtnVisible(btn, false);
        });
        if (labExamBtn) {
            if (primarySubmodule && primarySubQuestions.length > 0) {
                setBtnVisible(labExamBtn, true);
                labExamBtn.onclick = () => this.renderSubmoduleSubModes(courseName, primarySubmodule);
            } else {
                setBtnVisible(labExamBtn, false);
            }
        }
        const hasRegular = regularQuestions.length > 0;
        if (topicBtn) {
            setBtnVisible(topicBtn, hasRegular);
            topicBtn.onclick = () => this.showTopicSelection(courseName, false);
        }
        if (sixEasyBtn) {
            setBtnVisible(sixEasyBtn, hasRegular);
            sixEasyBtn.onclick = () => Navigation.startQuiz(courseName, "six_easy");
        }
        if (sixHardBtn) {
            setBtnVisible(sixHardBtn, hasRegular);
            sixHardBtn.onclick = () => Navigation.startQuiz(courseName, "six_hard");
        }

        if (practiceBtn) {
            if (hasRegular && regularLabels.has("practice")) {
                setBtnVisible(practiceBtn, true);
                practiceBtn.onclick = () => Navigation.startQuiz(courseName, "practice");
            } else {
                setBtnVisible(practiceBtn, false);
            }
        }

        if (examBtn) {
            if (hasRegular && regularLabels.has("exam")) {
                setBtnVisible(examBtn, true);
                examBtn.onclick = () => Navigation.startQuiz(courseName, "exam");
            } else {
                setBtnVisible(examBtn, false);
            }
        }

    },

    renderTheorySubModes(courseName) {
        document.getElementById("app-content").style.display = "block";
        document.getElementById("menu").style.display = "none";
        document.getElementById("topic-selection").style.display = "none";
        document.getElementById("quiz").style.display = "none";
        document.getElementById("mode-selection").style.display = "block";

        document.getElementById("selected-course-title-mode").innerText = `${courseName} — Theory`;
        const backBtn = document.getElementById("back-to-courses-from-mode");
        backBtn.innerText = "← Back";
        backBtn.onclick = () => this.renderModeSelection(courseName);

        let questions = [];
        for (const cat in State.coursesData) {
            if (State.coursesData[cat][courseName]) {
                questions = (State.coursesData[cat][courseName].data || []).filter(q => q.question_type !== "python_code");
                break;
            }
        }
        const labels = new Set(questions.map(q => q.label).filter(Boolean));

        const sandboxBtn = document.getElementById("mode-sandbox");
        const theoryBtn = document.getElementById("mode-theory");
        const challengesBtn = document.getElementById("mode-code-challenges");
        const labExamBtn = document.getElementById("mode-lab-exam");
        const topicBtn = document.getElementById("mode-topic");
        const sixEasyBtn = document.getElementById("mode-six-easy");
        const sixHardBtn = document.getElementById("mode-six-hard");
        const practiceBtn = document.getElementById("mode-practice");
        const examBtn = document.getElementById("mode-exam");

        const setBtnVisible = (btn, visible) => {
            if (!btn) return;
            btn.hidden = !visible;
            btn.style.display = visible ? "" : "none";
        };

        [sandboxBtn, theoryBtn, challengesBtn, labExamBtn].forEach(btn => {
            setBtnVisible(btn, false);
        });

        if (topicBtn) {
            setBtnVisible(topicBtn, true);
            topicBtn.onclick = () => this.showTopicSelection(courseName, true);
        }
        if (sixEasyBtn) {
            setBtnVisible(sixEasyBtn, true);
            sixEasyBtn.onclick = () => Navigation.startQuiz(courseName, "six_easy");
        }
        if (sixHardBtn) {
            setBtnVisible(sixHardBtn, true);
            sixHardBtn.onclick = () => Navigation.startQuiz(courseName, "six_hard");
        }
        if (practiceBtn) {
            setBtnVisible(practiceBtn, labels.has("practice") || questions.length > 0);
            practiceBtn.onclick = () => Navigation.startQuiz(courseName, "practice");
        }
        if (examBtn) {
            setBtnVisible(examBtn, labels.has("exam") || questions.length > 0);
            examBtn.onclick = () => Navigation.startQuiz(courseName, "exam");
        }
    },

    renderLabExamSubModes(courseName) {
        const { courseInfo } = findCourseInfo(State.coursesData, courseName, State.currentCategory);
        const sub = getCourseSubmodules(courseInfo)[0] || { id: "lab_exam", label: "Lab Exam Prep" };
        this.renderSubmoduleSubModes(courseName, sub);
    },

    renderSubmoduleSubModes(courseName, submodule) {
        document.getElementById("app-content").style.display = "block";
        document.getElementById("menu").style.display = "none";
        document.getElementById("topic-selection").style.display = "none";
        document.getElementById("quiz").style.display = "none";
        document.getElementById("mode-selection").style.display = "block";

        const subId = submodule.id;
        const subLabel = submodule.label || subId;
        document.getElementById("selected-course-title-mode").innerText = `${courseName} — ${subLabel}`;
        const backBtn = document.getElementById("back-to-courses-from-mode");
        backBtn.innerText = "← Back";
        backBtn.onclick = () => this.renderModeSelection(courseName);

        const sandboxBtn = document.getElementById("mode-sandbox");
        const theoryBtn = document.getElementById("mode-theory");
        const challengesBtn = document.getElementById("mode-code-challenges");
        const labExamBtn = document.getElementById("mode-lab-exam");
        const topicBtn = document.getElementById("mode-topic");
        const sixEasyBtn = document.getElementById("mode-six-easy");
        const sixHardBtn = document.getElementById("mode-six-hard");
        const practiceBtn = document.getElementById("mode-practice");
        const examBtn = document.getElementById("mode-exam");

        const setBtnVisible = (btn, visible) => {
            if (!btn) return;
            btn.hidden = !visible;
            btn.style.display = visible ? "" : "none";
        };

        [sandboxBtn, theoryBtn, challengesBtn, labExamBtn].forEach(btn => {
            setBtnVisible(btn, false);
        });

        if (topicBtn) {
            setBtnVisible(topicBtn, true);
            topicBtn.onclick = () => this.showTopicSelection(courseName, subId);
        }
        if (sixEasyBtn) {
            setBtnVisible(sixEasyBtn, true);
            sixEasyBtn.onclick = () => Navigation.startQuiz(courseName, `${subId}_six_easy`);
        }
        if (sixHardBtn) {
            setBtnVisible(sixHardBtn, true);
            sixHardBtn.onclick = () => Navigation.startQuiz(courseName, `${subId}_six_hard`);
        }
        if (practiceBtn) {
            setBtnVisible(practiceBtn, true);
            practiceBtn.onclick = () => Navigation.startQuiz(courseName, `${subId}_practice`);
        }
        if (examBtn) {
            setBtnVisible(examBtn, true);
            examBtn.onclick = () => Navigation.startQuiz(courseName, subId);
        }
    },

    showTopicSelection(courseName, scope = false) {
        const isPythonTheory = scope === true || scope === "python_theory";
        const { courseInfo } = findCourseInfo(State.coursesData, courseName, State.currentCategory);
        const submodules = getCourseSubmodules(courseInfo);
        const submoduleIds = getSubmoduleIds(courseInfo);
        const activeSubmodule = typeof scope === "string" && submoduleIds.has(scope)
            ? submodules.find(s => s.id === scope)
            : null;

        document.getElementById("app-content").style.display = "block";
        document.getElementById("menu").style.display = "none";
        document.getElementById("mode-selection").style.display = "none";
        document.getElementById("topic-selection").style.display = "block";
        document.getElementById("quiz").style.display = "none";
        
        document.getElementById("selected-course-title").innerText = isPythonTheory
            ? `${courseName} — Theory`
            : activeSubmodule
                ? `${courseName} — ${activeSubmodule.label}`
                : courseName;
        const backBtn = document.getElementById("back-to-courses");
        backBtn.innerText = isPythonTheory
            ? "← Back to Theory"
            : activeSubmodule
                ? `← Back to ${activeSubmodule.label}`
                : "← Back to Courses";
        backBtn.onclick = () => {
            if (isPythonTheory) this.renderTheorySubModes(courseName);
            else if (activeSubmodule) this.renderSubmoduleSubModes(courseName, activeSubmodule);
            else this.renderModeSelection(courseName);
        };

        let questions = [];
        if (courseInfo && courseInfo.data) {
            if (isPythonTheory) {
                questions = courseInfo.data.filter(q => q.question_type !== "python_code");
            } else if (activeSubmodule) {
                questions = courseInfo.data.filter(q => q.submodule === activeSubmodule.id);
            } else {
                questions = courseInfo.data.filter(q => !submoduleIds.has(q.submodule));
            }
        }

        const topics = new Set();
        questions.forEach(q => {
            if (q.topics) q.topics.forEach(t => topics.add(t));
        });

        const topicList = document.getElementById("topic-list");
        topicList.innerHTML = "";
        const sortedTopics = Array.from(topics).sort();
        const selectedTopics = new Set();

        // Create Select All Button
        const selectAllContainer = document.createElement("div");
        selectAllContainer.style.marginBottom = "1rem";
        selectAllContainer.style.gridColumn = "1 / -1";
        
        const selectAllBtn = document.createElement("button");
        selectAllBtn.innerText = "Select All Topics";
        selectAllBtn.className = "alternative";
        selectAllBtn.style.width = "auto";
        selectAllBtn.style.margin = "0";
        selectAllBtn.onclick = () => {
            const checkboxes = topicList.querySelectorAll("input[type='checkbox']");
            checkboxes.forEach(cb => {
                cb.checked = true;
                cb.dispatchEvent(new Event('change'));
            });
        };
        selectAllContainer.appendChild(selectAllBtn);
        topicList.appendChild(selectAllContainer);

        sortedTopics.forEach(topic => {
            const label = document.createElement("label");
            label.className = "topic-btn";
            const checkbox = document.createElement("input");
            checkbox.type = "checkbox";
            checkbox.onchange = () => {
                if (checkbox.checked) {
                    selectedTopics.add(topic);
                    label.classList.add("selected");
                } else {
                    selectedTopics.delete(topic);
                    label.classList.remove("selected");
                }
            };
            label.appendChild(checkbox);
            label.appendChild(document.createTextNode(topic));
            topicList.appendChild(label);
        });

        document.getElementById("start-quiz-btn").onclick = () => {
            if (selectedTopics.size === 0) {
                alert("Please select at least one topic.");
                return;
            }
            const topicMode = activeSubmodule ? `${activeSubmodule.id}_topic` : "topic";
            Navigation.startQuiz(courseName, topicMode, { selectedTopics: Array.from(selectedTopics) });
        };
    }
};
