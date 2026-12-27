#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the traffic conservation law $u_t + F(u)_x = 0$ with $F(u) = u(1 - u)$ on $(-1, 1)$ and initial data $u(x, 0) = 0.8$ for $x < 0$, $u(x, 0) = 0.2$ for $x > 0$ (boundary values held at $0.8$ and $0.2$). The problem is solved with first-order FVM using either the Roe flux or the Engquist–Osher flux. Which statement describes the numerical solutions at $T = 0.5$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Both methods produce a stationary shock.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The Roe method produces a stationary discontinuity, whereas the Engquist–Osher method produces a rarefaction wave.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The Roe method produces a rarefaction wave, whereas the Engquist–Osher method produces a stationary discontinuity.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Both methods produce a shock propagating to the right.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Both methods produce a rarefaction wave, but the Roe method is less diffusive.

#expl_page(include "../explanations/sc_exam_36.typ")
#formulae_page(include "../formulae/sc_exam_36.typ")
#steps_page(include "../solution_steps/sc_exam_36.typ")
#prereq_page(include "../prerequisites/sc_exam_36.typ")
