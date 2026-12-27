#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the 1D heat equation $u_t = u_(x x)$ on $(0, b)$ with Robin condition $-u_x (0, t) + alpha u(0, t) = g(t)$ ($alpha > 0$) at $x = 0$ and Dirichlet condition at $x = b$. Using the explicit FTCS method, compare two treatments at $x_0 = 0$:
- *Case I:* First-order forward difference $u_x (0, t_n) approx (u_1^n - u_0^n)/h$ to eliminate $u_0^n$ directly.
- *Case II:* Second-order centered ghost difference $u_x (0, t_n) approx (u_1^n - u_(-1)^n)/(2 h)$, substituting $u_(-1)^n$ into the FTCS update at $x_0 = 0$.
Which pair of time-step restrictions ensures the discrete maximum principle?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Case I: $Delta t <= h^2 / 2$, Case II: $Delta t <= h^2 / 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Case I: $Delta t <= h^2 / (2(1 + alpha h))$, Case II: $Delta t <= h^2 / 2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Case I: $Delta t <= h^2 / 2$, Case II: $Delta t <= h^2 / (2(1 + alpha h))$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Case I: $Delta t <= h^2 / (2(1 + alpha h))$, Case II: $Delta t <= h^2 / (2(1 + alpha h))$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Case I: $Delta t <= h^2$, Case II: $Delta t <= h^2 / (1 + alpha h)$.

#expl_page(include "../explanations/sc_exam_16.typ")
#formulae_page(include "../formulae/sc_exam_16.typ")
#steps_page(include "../solution_steps/sc_exam_16.typ")
#prereq_page(include "../prerequisites/sc_exam_16.typ")
