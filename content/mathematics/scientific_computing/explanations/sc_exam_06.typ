#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Let $bold(v) = (dif bold(u))/(dif t)$ and left-multiply the semidiscrete system by $bold(v)^T H$:
$ bold(v)^T H bold(u)_(t t) = c^2 bold(v)^T H D_2 bold(u) + alpha_0 v_0 (S bold(u))_0 + gamma_0 v_0^2 + alpha_N v_N (S bold(u))_N + gamma_N v_N^2. $
Using $H D_2 = -M + B S$:
$ c^2 bold(v)^T H D_2 bold(u) = -c^2 bold(v)^T M bold(u) + c^2 v_N (S bold(u))_N - c^2 v_0 (S bold(u))_0. $
By symmetry of $H$ and $M$, $(dif E_h)/(dif t) = bold(v)^T H bold(u)_(t t) + c^2 bold(v)^T M bold(u)$. Therefore:
$ (dif E_h)/(dif t) = (alpha_0 - c^2) v_0 (S bold(u))_0 + (alpha_N + c^2) v_N (S bold(u))_N + gamma_0 v_0^2 + gamma_N v_N^2. $
To cancel the indefinite cross-terms and keep the velocity terms non-positive, we require $alpha_0 = c^2$, $alpha_N = -c^2$, $gamma_0 <= 0$, and $gamma_N <= 0$.
