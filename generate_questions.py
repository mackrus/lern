import json
import os
import re

BOILERPLATE_PREFIXES = (
    "#import",
    "#include",
    "#expl_page",
    "#formulae_page",
    "#steps_page",
    "#prereq_page",
)
LAYOUT_SET_RE = re.compile(r"^#set\s+(?:page|text)\s*\(")
PAGEBREAK_TOKEN = "#pagebreak()"


def _iter_top_level_events(text: str):
    """Yield (index, brace_depth, in_comment_or_string) while walking Typst source."""
    n = len(text)
    i = 0
    brace_depth = 0
    in_line_comment = False
    block_comment_depth = 0
    in_string = False

    while i < n:
        ch = text[i]
        nxt = text[i + 1] if i + 1 < n else ""

        if in_line_comment:
            yield i, brace_depth, True
            if ch == "\n":
                in_line_comment = False
            i += 1
            continue

        if block_comment_depth > 0:
            if ch == "/" and nxt == "*":
                yield i, brace_depth, True
                yield i + 1, brace_depth, True
                block_comment_depth += 1
                i += 2
                continue
            if ch == "*" and nxt == "/":
                yield i, brace_depth, True
                yield i + 1, brace_depth, True
                block_comment_depth -= 1
                i += 2
                continue
            yield i, brace_depth, True
            i += 1
            continue

        if in_string:
            yield i, brace_depth, True
            if ch == "\\" and i + 1 < n:
                yield i + 1, brace_depth, True
                i += 2
                continue
            if ch == '"':
                in_string = False
            i += 1
            continue

        if ch == "/" and nxt == "/":
            in_line_comment = True
            yield i, brace_depth, True
            i += 1
            continue
        if ch == "/" and nxt == "*":
            block_comment_depth = 1
            yield i, brace_depth, True
            yield i + 1, brace_depth, True
            i += 2
            continue
        if ch == '"':
            in_string = True
            yield i, brace_depth, True
            i += 1
            continue

        if ch == "{":
            yield i, brace_depth, False
            brace_depth += 1
        elif ch == "}":
            brace_depth = max(0, brace_depth - 1)
            yield i, brace_depth, False
        else:
            yield i, brace_depth, False
        i += 1


def split_top_level_pagebreaks(text: str) -> list[str]:
    """Split on `#pagebreak()` only at top level and outside comments/strings."""
    parts = []
    start = 0
    pb_len = len(PAGEBREAK_TOKEN)
    for i, depth, masked in _iter_top_level_events(text):
        if not masked and depth == 0 and text.startswith(PAGEBREAK_TOKEN, i):
            parts.append(text[start:i])
            start = i + pb_len
    parts.append(text[start:])
    return parts


def is_boilerplate_line(line: str, extra_prefixes: tuple[str, ...] = ()) -> bool:
    stripped = line.strip()
    if any(stripped.startswith(p) for p in (*BOILERPLATE_PREFIXES, *extra_prefixes)):
        return True
    return bool(LAYOUT_SET_RE.match(stripped))


def clean_typst_block(text: str, extra_prefixes: tuple[str, ...] = ()) -> str:
    """Strip top-level boilerplate lines while preserving comments/strings/nested blocks."""
    lines = text.splitlines(keepends=True)
    if not lines:
        return ""

    # Determine brace depth and comment/string mask at the start of each line.
    line_starts = []
    pos = 0
    for line in lines:
        line_starts.append(pos)
        pos += len(line)

    start_set = {idx: li for li, idx in enumerate(line_starts)}
    line_meta = [(0, False)] * len(lines)
    for i, depth, masked in _iter_top_level_events(text):
        if i in start_set:
            line_meta[start_set[i]] = (depth, masked)

    kept = []
    for line, (depth, masked) in zip(lines, line_meta):
        if depth == 0 and not masked and is_boilerplate_line(line, extra_prefixes):
            continue
        kept.append(line)
    return "".join(kept).strip()


# Emit JS module for Typst-WASM from the single source of truth content/preamble.typ
preamble_path = os.path.join("content", "preamble.typ")
with open(preamble_path, "r", encoding="utf-8") as f:
    typst_preamble = f.read().strip()

os.makedirs(os.path.join("dist", "js"), exist_ok=True)
with open(os.path.join("dist", "js", "typst-preamble.js"), "w", encoding="utf-8") as f:
    f.write(
        "// Auto-generated from content/preamble.typ by generate_questions.py\n"
        f"export const TYPST_PREAMBLE = {json.dumps(typst_preamble)};\n"
    )


# Structure: { "Category": { "course_name": [questions] } }
library = {}

content_root = "content"

for category in sorted(os.listdir(content_root)):
    category_path = os.path.join(content_root, category)
    if not os.path.isdir(category_path):
        continue

    library[category.title()] = {}

    for course_dir in sorted(os.listdir(category_path)):
        course_path = os.path.join(category_path, course_dir)
        if not os.path.isdir(course_path):
            continue

        questions_path = os.path.join(course_path, "questions")
        if not os.path.exists(questions_path):
            continue

        # Load course metadata
        course_metadata = {}
        course_json_path = os.path.join(course_path, "course.json")
        if os.path.exists(course_json_path):
            with open(course_json_path, "r", encoding="utf-8") as f:
                course_metadata = json.load(f)

        # Check for flexible library format
        lib_path = os.path.join(questions_path, "library.json")
        if os.path.exists(lib_path):
            with open(lib_path, "r", encoding="utf-8") as f:
                library_data = json.load(f)
            display_name = course_dir.replace("_", " ").title()
            library[category.title()][display_name] = {
                "type": "flexible",
                "data": library_data,
                "description": course_metadata.get("description", ""),
                **course_metadata,
            }
            continue

        course_questions = []
        # Get all base filenames from content/category/course/questions/*.json
        json_files = sorted(
            f for f in os.listdir(questions_path) if f.endswith(".json")
        )

        for json_file in json_files:
            base = json_file.replace(".json", "")
            metadata_path = os.path.join(questions_path, json_file)
            with open(metadata_path, "r", encoding="utf-8") as f:
                metadata = json.load(f)
            question_type = metadata.get("question_type")
            is_python_code = question_type == "python_code"
            num_alts = 0 if is_python_code else metadata.get("num_alternatives", 4)
            has_expl = metadata.get("has_explanation", False)
            has_formulae = metadata.get("has_formulae", False)
            has_solution_steps = metadata.get("has_solution_steps", False)
            has_prereqs = metadata.get("has_prerequisites", True)

            # Extract raw text from Typst files. Runtime rendering is handled by
            # Typst-WASM; no compiled SVG pages are needed in the question DB.
            question_raw = ""
            alt_raws = []
            typ_path = os.path.join(questions_path, f"{base}.typ")
            pages = []
            if os.path.exists(typ_path):
                with open(typ_path, "r", encoding="utf-8") as f:
                    typ_content = f.read()
                # Normalize: ensure #pagebreak() before alternatives styled with #set page(width: a_width
                normalized = re.sub(
                    r"(?<!#pagebreak\(\)\n)(?<!#pagebreak\(\))\s*(#set page\s*\(\s*width:\s*a_width)",
                    r"\n#pagebreak()\n\1",
                    typ_content,
                )
                pages = split_top_level_pagebreaks(normalized)
                question_raw = clean_typst_block(pages[0])

                for idx, p in enumerate(pages[1 : 1 + num_alts]):
                    if idx == num_alts - 1:
                        p = re.split(
                            r"#\s*(?:expl_page|formulae_page|steps_page|prereq_page)",
                            p,
                        )[0]
                    alt_raws.append(clean_typst_block(p))

            alternatives = []
            for i in range(num_alts):
                alternatives.append(
                    {
                        "content_raw": alt_raws[i] if i < len(alt_raws) else None,
                        "is_correct": i == metadata["correct_index"],
                    }
                )

            explanation_raw = ""
            if has_expl:
                expl_path = os.path.join(course_path, "explanations", f"{base}.typ")
                if os.path.exists(expl_path):
                    with open(expl_path, "r", encoding="utf-8") as f:
                        expl_content = f.read()
                    explanation_raw = clean_typst_block(expl_content, ("Explanation:",))

                if not explanation_raw and len(pages) > 1 + num_alts:
                    raw_p = pages[1 + num_alts]
                    clean_p = re.split(
                        r"#\s*(?:formulae_page|steps_page|prereq_page)", raw_p
                    )[0]
                    explanation_raw = clean_typst_block(clean_p, ("Explanation:",))

            formulae_raw = ""
            if has_formulae:
                form_path = os.path.join(course_path, "formulae", f"{base}.typ")
                if os.path.exists(form_path):
                    with open(form_path, "r", encoding="utf-8") as f:
                        form_content = f.read()
                    formulae_raw = clean_typst_block(form_content)

            solution_steps_raw = ""
            if has_solution_steps:
                steps_path = os.path.join(course_path, "solution_steps", f"{base}.typ")
                if os.path.exists(steps_path):
                    with open(steps_path, "r", encoding="utf-8") as f:
                        steps_content = f.read()
                    solution_steps_raw = clean_typst_block(steps_content)

            prerequisites_raw = ""
            if has_prereqs:
                prereq_path = os.path.join(course_path, "prerequisites", f"{base}.typ")
                if os.path.exists(prereq_path):
                    with open(prereq_path, "r", encoding="utf-8") as f:
                        prereq_content = f.read()
                    prerequisites_raw = clean_typst_block(prereq_content)

            q_entry = {
                "id": base,
                "label": metadata.get("label"),
                "difficulty": metadata.get("difficulty", "medium"),
                "topics": metadata.get("topics", []),
                "references": metadata.get("references", []),
                "question_raw": question_raw,
                "prerequisites_raw": prerequisites_raw,
                "formulae_raw": formulae_raw,
                "solution_steps_raw": solution_steps_raw,
                "explanation_raw": explanation_raw,
                "alternatives": alternatives,
            }
            if metadata.get("submodule"):
                q_entry["submodule"] = metadata["submodule"]
            if is_python_code:
                q_entry["question_type"] = "python_code"
                q_entry["starter_code"] = metadata.get("starter_code", "")
                if metadata.get("setup_code"):
                    q_entry["setup_code"] = metadata["setup_code"]
                q_entry["test_cases"] = metadata.get("test_cases", [])

            course_questions.append(q_entry)

        if course_questions:
            display_name = course_dir.replace("_", " ").title()
            course_metadata = {}
            course_metadata_path = os.path.join(course_path, "course.json")
            if os.path.exists(course_metadata_path):
                with open(course_metadata_path, "r", encoding="utf-8") as f:
                    course_metadata = json.load(f)

            library[category.title()][display_name] = {
                "type": "static",
                "data": course_questions,
                **course_metadata,
            }

manifest = {}
courses_out_root = os.path.join("dist", "courses")
os.makedirs(courses_out_root, exist_ok=True)

for cat_name, courses in library.items():
    manifest[cat_name] = {}
    cat_slug = re.sub(r"[^a-z0-9_-]+", "_", cat_name.lower()).strip("_")
    cat_out_dir = os.path.join(courses_out_root, cat_slug)
    os.makedirs(cat_out_dir, exist_ok=True)

    for course_name, course_obj in courses.items():
        course_slug = re.sub(r"[^a-z0-9_()-]+", "_", course_name.lower()).strip("_")
        rel_path = f"courses/{cat_slug}/{course_slug}.json"
        with open(os.path.join("dist", rel_path), "w", encoding="utf-8") as cf:
            json.dump(course_obj, cf)

        entry = {
            "type": course_obj.get("type", "static"),
            "description": course_obj.get("description", ""),
            "course_file": rel_path,
            "question_count": len(course_obj.get("data", [])),
        }
        if course_obj.get("kind"):
            entry["kind"] = course_obj["kind"]
        if course_obj.get("submodules"):
            entry["submodules"] = course_obj["submodules"]
        manifest[cat_name][course_name] = entry

with open("dist/manifest.json", "w", encoding="utf-8") as mf:
    json.dump(manifest, mf, indent=2, ensure_ascii=False)

with open("dist/questions.json", "w", encoding="utf-8") as out:
    json.dump(library, out)
