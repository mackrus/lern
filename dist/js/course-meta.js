export function findCourseInfo(coursesData, courseName, preferredCategory = null) {
    if (!coursesData || !courseName) return { categoryName: preferredCategory, courseInfo: null };
    if (preferredCategory && coursesData[preferredCategory]?.[courseName]) {
        return { categoryName: preferredCategory, courseInfo: coursesData[preferredCategory][courseName] };
    }
    for (const cat in coursesData) {
        if (coursesData[cat]?.[courseName]) {
            return { categoryName: cat, courseInfo: coursesData[cat][courseName] };
        }
    }
    return { categoryName: preferredCategory, courseInfo: null };
}

export function getCourseSubmodules(courseInfo, questions = null) {
    if (Array.isArray(courseInfo?.submodules) && courseInfo.submodules.length > 0) {
        return courseInfo.submodules;
    }
    // Fallback for legacy/mocked courses lacking explicit submodules metadata
    const list = questions || courseInfo?.data || [];
    const seen = new Set();
    const inferred = [];
    for (const q of list) {
        if (q?.submodule && !seen.has(q.submodule)) {
            seen.add(q.submodule);
            inferred.push({
                id: q.submodule,
                label: q.submodule.replace(/_/g, " ").replace(/\b\w/g, c => c.toUpperCase()),
                button_id: q.submodule === "lab_exam" ? "mode-lab-exam" : null,
            });
        }
    }
    return inferred;
}

export function getSubmoduleIds(courseInfo, questions = null) {
    return new Set(getCourseSubmodules(courseInfo, questions).map(s => s.id));
}

export function resolveSubmoduleForMode(mode, courseInfo, questions = null) {
    if (typeof mode !== "string") return null;
    const submodules = getCourseSubmodules(courseInfo, questions);
    for (const sub of submodules) {
        if (mode === sub.id || mode.startsWith(`${sub.id}_`)) {
            return sub;
        }
    }
    return null;
}

export function isPythonCourse(courseInfo, courseName = "", questions = null) {
    if (courseInfo?.kind === "python") return true;
    const list = questions || courseInfo?.data || [];
    if (Array.isArray(list) && list.some(q => q?.question_type === "python_code")) return true;
    return typeof courseName === "string" && courseName.toLowerCase() === "python";
}

export function isFlexibleCourse(courseInfo, categoryName = "") {
    if (courseInfo?.kind === "flexible" || courseInfo?.type === "flexible") return true;
    return typeof categoryName === "string" && categoryName.toLowerCase() === "biology";
}
