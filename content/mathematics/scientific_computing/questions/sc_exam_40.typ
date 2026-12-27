#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider $u_t + (u^3 / 3)_x = 0$ on $(0, 1)$ with periodic boundary conditions and initial data $u(x, 0) = 1$ on $[0.2, 0.5]$ and $0$ elsewhere, solved to $T = 0.4$ with $N = 200$ and $Delta t = 0.8 h$ using local Lax–Friedrichs (Rusanov) versus global Lax–Friedrichs ($alpha = 1$). What are the explicit dissipation coefficients, which method is more diffusive, and what is the discrete mass $M^n$ at $t = T$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_"loc" = |u_L^2 - u_R^2|$ vs $alpha_"glob" = 1/3$; local LF is more diffusive; both conserve $M^n = 0.3$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_"loc" = max{u_L^2, u_R^2}$ vs $alpha_"glob" = 1$; local LF is more diffusive; global LF loses mass.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_"loc" = (u_L^2 + u_R^2)/2$ vs $alpha_"glob" = 1$; global LF is more diffusive; neither conserves mass.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$alpha_"loc" = max{u_L^2, u_R^2}$ vs $alpha_"glob" = 1$; global LF is more diffusive; both conserve $M^n = 0.3$.

#expl_page(include "../explanations/sc_exam_40.typ")
#formulae_page(include "../formulae/sc_exam_40.typ")
#steps_page(include "../solution_steps/sc_exam_40.typ")
#prereq_page(include "../prerequisites/sc_exam_40.typ")
