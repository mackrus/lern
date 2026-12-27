#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Left-multiply the semidiscrete ODE by $bold(u)^T H$ and use $H H^(-1) = I$ and the symmetry of $H$:
$ 1/2 dif/(dif t) norm(bold(u))_H^2 = kappa bold(u)^T H D_2 bold(u) + alpha_0 u_0 ((S bold(u))_0 - g) + alpha_N u_N ((S bold(u))_N + beta u_N). $
Substituting $H D_2 = -M + B S$ with $B = bold(e)_N bold(e)_N^T - bold(e)_0 bold(e)_0^T$:
$ kappa bold(u)^T H D_2 bold(u) = -kappa bold(u)^T M bold(u) + kappa u_N (S bold(u))_N - kappa u_0 (S bold(u))_0. $
For $g = 0$, collecting terms yields
$ 1/2 dif/(dif t) norm(bold(u))_H^2 = -kappa bold(u)^T M bold(u) + (alpha_0 - kappa) u_0 (S bold(u))_0 + (alpha_N + kappa) u_N (S bold(u))_N + alpha_N beta u_N^2. $
To cancel the indefinite cross-terms $u_0 (S bold(u))_0$ and $u_N (S bold(u))_N$, choose $alpha_0 = kappa$ and $alpha_N = -kappa$. The energy rate becomes
$ 1/2 dif/(dif t) norm(bold(u))_H^2 = -kappa bold(u)^T M bold(u) - kappa beta u_N^2 <= 0, $
since $kappa > 0$, $beta > 0$, and $M$ is symmetric positive semidefinite.
