#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

For the 2D Poisson equation $-nabla^2 u = f$ with mixed Dirichlet–Neumann boundary conditions (Neumann imposed by centered ghost-point elimination at $x = 0$), grid refinement with $h_1 = h_2 = h$ produces maximum errors $e(0.1) = 8.3383 times 10^(-3)$, $e(0.05) = 2.0765 times 10^(-3)$, $e(0.025) = 5.1863 times 10^(-4)$. What is the observed convergence order, and why does it match the pure Dirichlet problem?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
First order ($p approx 1$), because introducing a Neumann boundary lowers the interior truncation error.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Second order ($p approx 2$), because both the interior five-point stencil and the centered ghost-point Neumann approximation are $cal(O)(h^2)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Third order ($p approx 3$), because the ghost-point elimination cancels the leading $h^2$ term.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
Zero order (does not converge), because the matrix becomes nonsymmetric.

#expl_page(include "../explanations/sc_exam_11.typ")
#formulae_page(include "../formulae/sc_exam_11.typ")
#steps_page(include "../solution_steps/sc_exam_11.typ")
#prereq_page(include "../prerequisites/sc_exam_11.typ")
