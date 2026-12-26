pub mod quiz;

use quiz::{Quiz, Question, evaluate_text_answer};
use std::cell::RefCell;
use wasm_bindgen::prelude::*;

thread_local! {
    static QUIZ_STATE: RefCell<Option<Quiz>> = const { RefCell::new(None) };
}

fn with_quiz<R>(f: impl FnOnce(&Quiz) -> R) -> Option<R> {
    QUIZ_STATE.with(|cell| cell.borrow().as_ref().map(f))
}

fn with_quiz_mut<R>(f: impl FnOnce(&mut Quiz) -> R) -> Option<R> {
    QUIZ_STATE.with(|cell| cell.borrow_mut().as_mut().map(f))
}

#[wasm_bindgen]
pub fn init_quiz(questions_json: &str) -> Result<(), JsValue> {
    let questions: Vec<Question> = serde_json::from_str(questions_json)
        .map_err(|e| JsValue::from_str(&e.to_string()))?;

    QUIZ_STATE.with(|cell| {
        *cell.borrow_mut() = Some(Quiz::new(questions));
    });
    Ok(())
}

#[wasm_bindgen]
pub fn restore_quiz_state(
    current_index: usize,
    selections_json: &str,
    is_graded: bool,
) -> Result<(), JsValue> {
    let selections: Vec<Option<String>> = serde_json::from_str(selections_json)
        .map_err(|e| JsValue::from_str(&e.to_string()))?;

    with_quiz_mut(|quiz| {
        quiz.restore_state(current_index, selections, is_graded);
    });
    Ok(())
}

#[wasm_bindgen]
pub fn get_selections_json() -> Option<String> {
    with_quiz(|s| serde_json::to_string(&s.selections).ok()).flatten()
}

#[wasm_bindgen]
pub fn get_current_question_id() -> Option<String> {
    with_quiz(|s| s.current_question().map(|q| q.id.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_current_question_label() -> Option<String> {
    with_quiz(|s| s.current_question().and_then(|q| q.label.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_current_question_html() -> Option<String> {
    with_quiz(|s| s.current_question().map(|q| q.question_html.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_current_question_raw() -> Option<String> {
    with_quiz(|s| s.current_question().and_then(|q| q.question_raw.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_current_question_explanation_raw() -> Option<String> {
    with_quiz(|s| s.current_question().and_then(|q| q.explanation_raw.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_current_question_prerequisites_raw() -> Option<String> {
    with_quiz(|s| s.current_question().and_then(|q| q.prerequisites_raw.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_current_question_formulae_raw() -> Option<String> {
    with_quiz(|s| s.current_question().and_then(|q| q.formulae_raw.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_current_question_solution_steps_raw() -> Option<String> {
    with_quiz(|s| s.current_question().and_then(|q| q.solution_steps_raw.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_current_question_explanation_html() -> Option<String> {
    with_quiz(|s| s.current_question().and_then(|q| q.explanation_html.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_current_question_references_json() -> Option<String> {
    with_quiz(|s| {
        s.current_question()
            .and_then(|q| serde_json::to_string(&q.references).ok())
    })
    .flatten()
}

#[wasm_bindgen]
pub fn is_graded() -> bool {
    with_quiz(|s| s.is_graded).unwrap_or(false)
}

#[wasm_bindgen]
pub fn grade_quiz() {
    with_quiz_mut(|quiz| quiz.grade());
}

#[wasm_bindgen]
pub fn evaluate_text_answer_wasm(user: &str, expected: &str) -> f64 {
    evaluate_text_answer(user, expected)
}

#[wasm_bindgen]
pub fn select_answer(answer: String) {
    with_quiz_mut(|quiz| quiz.select_answer(answer));
}

#[wasm_bindgen]
pub fn get_current_selection() -> Option<String> {
    with_quiz(|s| s.get_current_selection()).flatten()
}

#[wasm_bindgen]
pub fn next_question() {
    with_quiz_mut(|quiz| quiz.next_question());
}

#[wasm_bindgen]
pub fn previous_question() {
    with_quiz_mut(|quiz| quiz.previous_question());
}

#[wasm_bindgen]
pub fn set_question_index(index: usize) {
    with_quiz_mut(|quiz| quiz.set_question_index(index));
}

#[wasm_bindgen]
pub fn can_go_back() -> bool {
    with_quiz(|s| s.can_go_back()).unwrap_or(false)
}

#[wasm_bindgen]
pub fn get_alternatives_count() -> usize {
    with_quiz(|s| s.current_question().map(|q| q.alternatives.len()).unwrap_or(0)).unwrap_or(0)
}

#[wasm_bindgen]
pub fn get_alternative_html(index: usize) -> Option<String> {
    with_quiz(|s| {
        s.current_question()?
            .alternatives
            .get(index)
            .map(|a| a.content_html.clone())
    })
    .flatten()
}

#[wasm_bindgen]
pub fn get_alternative_raw(index: usize) -> Option<String> {
    with_quiz(|s| {
        s.current_question()?
            .alternatives
            .get(index)
            .and_then(|a| a.content_raw.clone())
    })
    .flatten()
}

#[wasm_bindgen]
pub fn is_alternative_correct(index: usize) -> bool {
    with_quiz(|s| {
        s.current_question()
            .and_then(|q| q.alternatives.get(index))
            .map(|a| a.is_correct)
            .unwrap_or(false)
    })
    .unwrap_or(false)
}

#[wasm_bindgen]
pub fn is_finished() -> bool {
    with_quiz(|s| s.is_graded).unwrap_or(true)
}

#[wasm_bindgen]
pub fn get_current_question_index() -> usize {
    with_quiz(|s| s.current_question_index()).unwrap_or(0)
}

#[wasm_bindgen]
pub fn get_total_questions() -> usize {
    with_quiz(|s| s.total_questions()).unwrap_or(0)
}

#[wasm_bindgen]
pub fn get_incorrect_indices() -> Vec<usize> {
    with_quiz(|s| s.incorrect_question_indices()).unwrap_or_default()
}

#[wasm_bindgen]
pub fn get_question_html_by_index(index: usize) -> Option<String> {
    with_quiz(|s| s.questions.get(index).map(|q| q.question_html.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_question_raw_by_index(index: usize) -> Option<String> {
    with_quiz(|s| s.questions.get(index).and_then(|q| q.question_raw.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_explanation_html_by_index(index: usize) -> Option<String> {
    with_quiz(|s| s.questions.get(index).and_then(|q| q.explanation_html.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_explanation_raw_by_index(index: usize) -> Option<String> {
    with_quiz(|s| s.questions.get(index).and_then(|q| q.explanation_raw.clone())).flatten()
}

#[wasm_bindgen]
pub fn get_references_json_by_index(index: usize) -> Option<String> {
    with_quiz(|s| {
        s.questions
            .get(index)
            .and_then(|q| serde_json::to_string(&q.references).ok())
    })
    .flatten()
}

#[wasm_bindgen]
pub fn get_score() -> f64 {
    with_quiz(|s| s.get_score()).unwrap_or(0.0)
}

#[wasm_bindgen]
pub fn get_topic_stats_json() -> Option<String> {
    with_quiz(|s| serde_json::to_string(&s.get_topic_stats()).ok()).flatten()
}
