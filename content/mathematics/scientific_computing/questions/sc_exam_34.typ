#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider Burgers' equation $u_t + (u^2 / 2)_x = 0$ with initial data
$ u(x, 0) = cases(2 & x < 0, 1 & 0 < x < 1, 0 & x > 1). $
Two shock waves form at $t = 0$. At what point $(x^*, t^*)$ do they collide, and what is the trajectory $s_3 (t)$ of the single merged shock for $t >= t^*$?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Collision at $(x^*, t^*) = (2.0, 2)$; merged shock trajectory $s_3 (t) = t$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Collision at $(x^*, t^*) = (1.5, 1)$; merged shock trajectory $s_3 (t) = t + 0.5$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Collision at $(x^*, t^*) = (1.5, 1)$; merged shock trajectory $s_3 (t) = t - 0.5$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Collision at $(x^*, t^*) = (1.0, 1)$; merged shock trajectory $s_3 (t) = 1.5 t - 0.5$.

#expl_page(include "../explanations/sc_exam_34.typ")
#formulae_page(include "../formulae/sc_exam_34.typ")
#steps_page(include "../solution_steps/sc_exam_34.typ")
#prereq_page(include "../prerequisites/sc_exam_34.typ")
