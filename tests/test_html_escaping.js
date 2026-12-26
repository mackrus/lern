import assert from "node:assert/strict";

// Minimal DOM/browser stubs for importing frontend ES modules in Node
global.window = global;
global.document = {
    querySelectorAll: () => [],
    createElement: (tag) => ({
        tagName: tag.toUpperCase(),
        className: "",
        innerHTML: "",
        textContent: "",
        children: [],
        appendChild(child) {
            this.children.push(child);
            return child;
        },
    }),
};

const { escapeHtml } = await import("../dist/js/html.js");

// 1. escapeHtml unit tests
assert.equal(
    escapeHtml('<script>alert("xss")</script>'),
    "&lt;script&gt;alert(&quot;xss&quot;)&lt;/script&gt;"
);
assert.equal(
    escapeHtml("<img src=x onerror='alert(1)'> & test"),
    "&lt;img src=x onerror=&#39;alert(1)&#39;&gt; &amp; test"
);
assert.equal(escapeHtml(null), "");
assert.equal(escapeHtml(undefined), "");
assert.equal(escapeHtml(42), "42");
console.log("  ✓ escapeHtml handles tags, quotes, ampersands, null/undefined");

// 2. diffStrings escaping test
const { diffStrings } = await import("../dist/js/render.js");

const diffMismatch = diffStrings("<img src=x onerror=alert(1)>", "Betula pendula");
assert.ok(!diffMismatch.userHtml.includes("<img"), "userHtml must not contain raw <img tag");
assert.ok(diffMismatch.userHtml.includes("&lt;"), "userHtml must contain escaped '<'");
assert.ok(diffMismatch.userHtml.includes("&gt;"), "userHtml must contain escaped '>'");
assert.ok(!diffMismatch.correctHtml.includes("<img"), "correctHtml must not contain raw <img tag");

const diffExact = diffStrings("<script>alert(1)</script>", "<script>alert(1)</script>");
assert.equal(diffExact.userHtml, "&lt;script&gt;alert(1)&lt;/script&gt;");
assert.equal(diffExact.correctHtml, "&lt;script&gt;alert(1)&lt;/script&gt;");
console.log("  ✓ diffStrings escapes HTML payloads in both mismatch and exact-match cases");

// 3. PythonIDE.renderTestResultsList escaping test
const { PythonIDE } = await import("../dist/js/python-ide.js");

const makeEl = () => ({
    className: "",
    innerHTML: "",
    textContent: "",
    children: [],
    appendChild(child) {
        this.children.push(child);
        return child;
    },
});

const pendingList = makeEl();
const pendingSummary = makeEl();
PythonIDE.renderTestResultsList(
    pendingList,
    pendingSummary,
    [{ label: "<b>test</b>" }],
    null
);
assert.equal(pendingList.children.length, 1);
assert.ok(!pendingList.children[0].innerHTML.includes("<b>test</b>"));
assert.ok(pendingList.children[0].innerHTML.includes("&lt;b&gt;test&lt;/b&gt;"));

const gradedList = makeEl();
const gradedSummary = makeEl();
PythonIDE.renderTestResultsList(
    gradedList,
    gradedSummary,
    [{ label: "<script>bad()</script>" }],
    {
        passed: false,
        passed_count: 0,
        total_count: 1,
        results: [{ passed: false, error: "<img src=x onerror=alert(1)>" }],
    }
);
assert.equal(gradedList.children.length, 1);
const gradedHtml = gradedList.children[0].innerHTML;
assert.ok(!gradedHtml.includes("<script>"));
assert.ok(gradedHtml.includes("&lt;script&gt;bad()&lt;/script&gt;"));
assert.ok(!gradedHtml.includes("<img"));
assert.ok(gradedHtml.includes("&lt;img src=x onerror=alert(1)&gt;"));
console.log("  ✓ PythonIDE.renderTestResultsList escapes test labels and errors");

console.log("HTML escaping tests passed!");
