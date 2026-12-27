#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the FTCS scheme applied to $u_t + a u_x = 0$ ($a > 0$), $u_j^(n+1) = u_j^n - nu/2 (u_(j+1)^n - u_(j-1)^n)$ with $nu = a Delta t / h$, what are the local truncation error order and the geometric CFL condition?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$tau_j^n = cal(O)(Delta t + h^2)$ and CFL condition $|nu| <= 1$ (necessary, not sufficient for stability).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$tau_j^n = cal(O)(Delta t^2 + h^2)$ and CFL condition $|nu| <= 1$ (necessary and sufficient).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$tau_j^n = cal(O)(Delta t + h)$ and CFL condition $|nu| <= 1/2$ (sufficient for stability).

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$tau_j^n = cal(O)(Delta t + h^2)$ and CFL condition $|nu| <= 2$ (necessary and sufficient).

#expl_page(include "../explanations/sc_ps_09.typ")
#formulae_page(include "../formulae/sc_ps_09.typ")
#steps_page(include "../solution_steps/sc_ps_09.typ")
#prereq_page(include "../prerequisites/sc_ps_09.typ")
