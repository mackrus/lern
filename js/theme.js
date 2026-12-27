import { State } from "./state.js";

/**
 * ThemeManager
 * Handles discipline themes (Mathematics, Physics, Biology, Default)
 * and Light/Dark modes cleanly without cluttering UI logic.
 */
export const ThemeManager = {
    DISCIPLINES: {
        MATHEMATICS: "mathematics",
        PHYSICS: "physics",
        BIOLOGY: "biology",
        PROGRAMMING: "programming",
        DEFAULT: "default"
    },

    CLASS_MAP: {
        mathematics: "math-mode",
        physics: "physics-mode",
        biology: "biology-mode",
        programming: "programming-mode",
        default: ""
    },

    currentDiscipline: "default",

    /**
     * Resolve normalized discipline key from category or course name string.
     */
    resolveDiscipline(name) {
        if (!name) return this.DISCIPLINES.DEFAULT;

        // Check if name or category exists in coursesData
        if (typeof State !== "undefined" && State && State.coursesData) {
            // If name is directly a category key
            if (State.coursesData[name]) {
                const lowerCat = name.toLowerCase();
                if (lowerCat.includes("math")) return this.DISCIPLINES.MATHEMATICS;
                if (lowerCat.includes("physic")) return this.DISCIPLINES.PHYSICS;
                if (lowerCat.includes("bio")) return this.DISCIPLINES.BIOLOGY;
                if (lowerCat.includes("program") || lowerCat.includes("python")) return this.DISCIPLINES.PROGRAMMING;
            }
            // If name is a course in any category
            for (const cat in State.coursesData) {
                if (State.coursesData[cat][name]) {
                    return this.resolveDiscipline(cat);
                }
            }
        }

        // Fallback string patterns
        const lower = name.toLowerCase();
        if (lower.includes("math") || lower.includes("calculus") || lower.includes("analysis") || lower.includes("algebra")) {
            return this.DISCIPLINES.MATHEMATICS;
        }
        if (lower.includes("physic") || lower.includes("quantum") || lower.includes("thermo") || lower.includes("climate") || lower.includes("mechanic")) {
            return this.DISCIPLINES.PHYSICS;
        }
        if (lower.includes("bio") || lower.includes("växt") || lower.includes("plant")) {
            return this.DISCIPLINES.BIOLOGY;
        }
        if (lower.includes("program") || lower.includes("python") || lower.includes("code")) {
            return this.DISCIPLINES.PROGRAMMING;
        }
        return this.DISCIPLINES.DEFAULT;
    },

    /**
     * Set active discipline theme on <body>.
     */
    setDiscipline(disciplineKey) {
        const body = document.body;
        this.currentDiscipline = disciplineKey || this.DISCIPLINES.DEFAULT;

        // Remove all discipline theme classes first
        Object.values(this.CLASS_MAP).forEach(cls => {
            if (cls) body.classList.remove(cls);
        });

        const newClass = this.CLASS_MAP[this.currentDiscipline];
        if (newClass) {
            body.classList.add(newClass);
        }
    },

    /**
     * Synchronize discipline theme based on category or course name.
     */
    syncWithCourse(categoryOrCourseName) {
        const discipline = this.resolveDiscipline(categoryOrCourseName);
        this.setDiscipline(discipline);
    },

    /**
     * Setup light/dark mode toggling and load persisted preference.
     */
    setupThemeToggle() {
        const MOON_SVG = `<svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"/></svg>`;
        const SUN_SVG = `<svg viewBox="0 0 24 24" width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41"/></svg>`;

        const toggle = document.getElementById("theme-toggle");
        const icon = document.getElementById("theme-icon");
        const body = document.body;

        const applyIcon = (isLight) => {
            if (icon) icon.innerHTML = isLight ? SUN_SVG : MOON_SVG;
            if (toggle) {
                toggle.setAttribute("aria-label", isLight ? "Switch to dark mode" : "Switch to light mode");
                toggle.setAttribute("title", isLight ? "Switch to dark mode" : "Switch to light mode");
            }
        };

        const savedTheme = localStorage.getItem("theme");
        const prefersLight = !savedTheme
            && typeof window !== "undefined"
            && typeof window.matchMedia === "function"
            && window.matchMedia("(prefers-color-scheme: light)").matches;
        if (savedTheme === "light" || prefersLight) {
            body.classList.add("light-mode");
            applyIcon(true);
        } else {
            body.classList.remove("light-mode");
            applyIcon(false);
        }

        if (toggle) {
            toggle.onclick = () => {
                body.classList.toggle("light-mode");
                const isLight = body.classList.contains("light-mode");
                applyIcon(isLight);
                localStorage.setItem("theme", isLight ? "light" : "dark");
                if (window.monaco && window.monaco.editor) {
                    window.monaco.editor.setTheme(isLight ? "vs" : "vs-dark");
                }
            };
        }
    }
};
