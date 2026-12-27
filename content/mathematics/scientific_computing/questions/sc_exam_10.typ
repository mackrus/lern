#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider $-nabla^2 u = f(x, y)$ on $Omega = [0, a] times [0, b]$ with $N_1$ interior nodes in $x$ and $N_2$ interior nodes in $y$ (spacings $h_1, h_2$). Replacing the Dirichlet condition on the left boundary $x = 0$ (excluding the corners $(0,0)$ and $(0,b)$) by the Neumann condition $u_x (0, y) = q(y)$ via a centered ghost-point difference gives what left-boundary equation, unknown count, and matrix property?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(2/h_1^2 + 2/h_2^2) u_(0,j) - (1/h_1^2) u_(1,j) - (u_(0,j-1) + u_(0,j+1))/h_2^2 = f_(0,j) - 2 q(y_j) / h_1$; $(N_1 + 1) N_2$ unknowns; symmetric matrix.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(2/h_1^2 + 2/h_2^2) u_(0,j) - (2/h_1^2) u_(1,j) - (u_(0,j-1) + u_(0,j+1))/h_2^2 = f_(0,j) - 2 q(y_j) / h_1$; $(N_1 + 1) N_2$ unknowns; nonsymmetric matrix.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(2/h_1^2 + 2/h_2^2) u_(0,j) - (2/h_1^2) u_(1,j) - (u_(0,j-1) + u_(0,j+1))/h_2^2 = f_(0,j) + 2 q(y_j) / h_1$; $(N_1 + 1) N_2$ unknowns; symmetric matrix.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(1/h_1^2 + 2/h_2^2) u_(0,j) - (1/h_1^2) u_(1,j) - (u_(0,j-1) + u_(0,j+1))/h_2^2 = f_(0,j) - q(y_j) / h_1$; $N_1 N_2$ unknowns; nonsymmetric matrix.

#expl_page(include "../explanations/sc_exam_10.typ")
#formulae_page(include "../formulae/sc_exam_10.typ")
#steps_page(include "../solution_steps/sc_exam_10.typ")
#prereq_page(include "../prerequisites/sc_exam_10.typ")
