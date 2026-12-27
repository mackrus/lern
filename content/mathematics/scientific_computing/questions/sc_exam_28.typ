#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the linear advection equation $u_t + a u_x = 0$ ($a != 0$), consider the FTCS scheme
$ u_j^(n+1) = u_j^n - nu / 2 (u_(j+1)^n - u_(j-1)^n), quad nu = (a Delta t)/h. $
Based on Fourier stability analysis, which statement is correct?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The scheme is stable if and only if $|nu| <= 1$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The scheme is stable if and only if $|nu| <= 1/2$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The scheme is unconditionally stable.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The scheme is unstable for every fixed $nu != 0$, regardless of how small $|nu|$ is.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
The scheme is stable for $0 < nu <= 1$ but unstable for $nu < 0$.

#expl_page(include "../explanations/sc_exam_28.typ")
#formulae_page(include "../formulae/sc_exam_28.typ")
#steps_page(include "../solution_steps/sc_exam_28.typ")
#prereq_page(include "../prerequisites/sc_exam_28.typ")
