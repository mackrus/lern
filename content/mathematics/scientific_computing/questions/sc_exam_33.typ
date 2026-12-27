#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the nonlinear conservation law $u_t + F(u)_x = 0$ with concave traffic flux $F(u) = u(1 - u)$ and piecewise constant initial data $u(x, 0) = u_L$ for $x < 0$, $u(x, 0) = u_R$ for $x > 0$, where $0 < u_L < u_R < 1$.

#align(center, box(width: 180pt, height: 74pt, {
  place(top + left, dx: 90pt, dy: 6pt, line(start: (0pt, 0pt), end: (0pt, 56pt), stroke: 0.8pt + black))
  place(top + left, dx: 10pt, dy: 62pt, line(start: (0pt, 0pt), end: (160pt, 0pt), stroke: 0.8pt + black))
  place(top + left, dx: 82pt, dy: -2pt, text(size: 10pt)[$u$])
  place(top + left, dx: 172pt, dy: 57pt, text(size: 10pt)[$x$])
  place(top + left, dx: 82pt, dy: 64pt, text(size: 9pt)[$0$])
  place(top + left, dx: 18pt, dy: 44pt, line(length: 72pt, stroke: 1.5pt + rgb("#1d4ed8")))
  place(top + left, dx: 90pt, dy: 18pt, line(start: (0pt, 0pt), end: (0pt, 26pt), stroke: (paint: rgb("#1d4ed8"), thickness: 1pt, dash: "dashed")))
  place(top + left, dx: 90pt, dy: 18pt, line(length: 72pt, stroke: 1.5pt + rgb("#1d4ed8")))
  place(top + left, dx: 46pt, dy: 31pt, text(size: 10pt)[$u_L$])
  place(top + left, dx: 122pt, dy: 5pt, text(size: 10pt)[$u_R$])
}))

Which statement describes the entropy solution for $t > 0$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A shock wave propagating with speed $S = u_L + u_R - 1$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A rarefaction wave bounded by the characteristic speeds $1 - 2 u_L$ and $1 - 2 u_R$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A shock wave propagating with speed $S = 1 - u_L - u_R$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
A shock wave propagating with speed $S = 1 - (u_L + u_R)/2$.

#expl_page(include "../explanations/sc_exam_33.typ")
#formulae_page(include "../formulae/sc_exam_33.typ")
#steps_page(include "../solution_steps/sc_exam_33.typ")
#prereq_page(include "../prerequisites/sc_exam_33.typ")
