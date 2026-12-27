#import "../../../template.typ": *
#set page(width: q_width, height: auto, margin: q_margin)
#set text(size: q_size)
#set list(..list_style)

Consider the constant-coefficient linear hyperbolic system $U_t + A U_x = 0$ on $[a, b]$, where $A = S D S^(-1)$ with $D = "diag"(lambda_1, dots, lambda_m)$ and all eigenvalues $lambda_k in RR without {0}$. Let $W = S^(-1) U$. Which statement correctly describes the decoupling, required boundary conditions, and upwind discretization?

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(w_k)_t + lambda_k (w_k)_x = 0$; prescribe $w_k$ at both $x = a$ and $x = b$ for every $k$; update using $A^+ Delta_- U_j^n$ only.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(w_k)_t + lambda_k (w_k)_x = 0$; prescribe $w_k$ at $x = a$ for $lambda_k > 0$ and at $x = b$ for $lambda_k < 0$; update $U_j^(n+1) = U_j^n - (Delta t)/h (A^+ Delta_- U_j^n + A^- Delta_+ U_j^n)$ with $A^plus.minus = S D^plus.minus S^(-1)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(w_k)_t + lambda_k (w_k)_x = 0$; prescribe $w_k$ at $x = a$ for $lambda_k < 0$ and at $x = b$ for $lambda_k > 0$; update $U_j^(n+1) = U_j^n - (Delta t)/h (A^+ Delta_+ U_j^n + A^- Delta_- U_j^n)$.

#pagebreak()
#set page(width: a_width, margin: a_margin)
#set text(size: a_size)
$(w_k)_t - lambda_k (w_k)_x = 0$; prescribe all $m$ components at $x = a$ regardless of the signs of $lambda_k$; use central differences with no CFL restriction.

#expl_page(include "../explanations/sc_exam_30.typ")
#formulae_page(include "../formulae/sc_exam_30.typ")
#steps_page(include "../solution_steps/sc_exam_30.typ")
#prereq_page(include "../prerequisites/sc_exam_30.typ")
