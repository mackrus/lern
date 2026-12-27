#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Integrating the conservation law $u_t + F(u)_x = 0$ over a cell $V_j = [x_(j-1/2), x_(j+1/2)]$ of width $h_j$ yields an exact ODE for the cell average $overline(u)_j (t) = 1/h_j integral_(V_j) u(x, t) dif x$. Which equation and numerical flux consistency condition are correct?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(dif overline(u)_j)/(dif t) = -1/h_j [F(u(x_(j+1/2), t)) - F(u(x_(j-1/2), t))]$, with consistency condition $hat(F)(u, u) = 0$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(dif overline(u)_j)/(dif t) = -[F(u(x_(j+1/2), t)) - F(u(x_(j-1/2), t))]$, with consistency condition $hat(F)(u, -u) = F(u)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(dif overline(u)_j)/(dif t) = -1/h_j [F(u(x_(j+1/2), t)) - F(u(x_(j-1/2), t))]$, with consistency condition $hat(F)(u, u) = F(u)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(dif overline(u)_j)/(dif t) = +1/h_j [F(u(x_(j+1/2), t)) - F(u(x_(j-1/2), t))]$, with consistency condition $hat(F)(u, u) = F(u)$.

#expl_page(include "../explanations/sc_ps_19.typ")
#formulae_page(include "../formulae/sc_ps_19.typ")
#steps_page(include "../solution_steps/sc_ps_19.typ")
#prereq_page(include "../prerequisites/sc_ps_19.typ")
