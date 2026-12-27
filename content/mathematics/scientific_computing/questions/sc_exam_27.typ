#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

The variable-speed advection equation $u_t + a(x) u_x = 0$ on $(-1, 1)$ has speed
$ a(x) = cases(2 & x <= -epsilon, 3/2 - 1/2 cos(pi x / epsilon) & -epsilon < x < 0, 1 & x >= 0) $
with $epsilon = 0.2$, initial data $u(x, 0) = exp(-100 (x + 0.5)^2)$, and boundary values $u(-1, t) = u(1, t) = 0$. Using the variable-speed Lax–Wendroff scheme
$ u_j^(n+1) = u_j^n - (Delta t)/(2 h) a_j (u_(j+1)^n - u_(j-1)^n) + (Delta t^2)/(2 h^2) a_j [a_(j+1/2) (u_(j+1)^n - u_j^n) - a_(j-1/2) (u_j^n - u_(j-1)^n)] $
with $N = 200$ ($h = 0.01$), $Delta t = 0.004$, and $T = 0.5$, what is $u(0.22, 0.5)$ rounded to four decimal places?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.6141$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.8297$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.8112$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.8473$

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$0.8640$

#expl_page(include "../explanations/sc_exam_27.typ")
#formulae_page(include "../formulae/sc_exam_27.typ")
#steps_page(include "../solution_steps/sc_exam_27.typ")
#prereq_page(include "../prerequisites/sc_exam_27.typ")
