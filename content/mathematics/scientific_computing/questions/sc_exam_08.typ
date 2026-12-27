#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the boundary-value problem $-(dif)/(dif x) (a(x) u'(x)) = f(x)$ on $(0, 1)$ with $u(0) = u(1) = 0$ and uniform grid $x_i = i h$, $h = 1/(N+1)$. Using the conservative staggered-flux discretization
$ -1/h^2 [a_(i+1/2) (u_(i+1) - u_i) - a_(i-1/2) (u_i - u_(i-1))] = f_i, $
write the scaled tridiagonal matrix $A$ (such that $1/h^2 A bold(u) = bold(f)$) for $a(x) = 1 + x$ and $N = 4$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mat(2.2, -1.2, 0, 0; -1.2, 2.6, -1.4, 0; 0, -1.4, 3.0, -1.6; 0, 0, -1.6, 3.4)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mat(2.4, -1.2, 0, 0; -1.4, 2.8, -1.4, 0; 0, -1.6, 3.2, -1.6; 0, 0, -1.8, 3.6)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mat(1.3, -1.1, 0, 0; -1.3, 1.5, -1.3, 0; 0, -1.5, 1.7, -1.5; 0, 0, -1.7, 1.9)$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$mat(2.4, -1.3, 0, 0; -1.3, 2.8, -1.5, 0; 0, -1.5, 3.2, -1.7; 0, 0, -1.7, 3.6)$

#expl_page(include "../explanations/sc_exam_08.typ")
#formulae_page(include "../formulae/sc_exam_08.typ")
#steps_page(include "../solution_steps/sc_exam_08.typ")
#prereq_page(include "../prerequisites/sc_exam_08.typ")
