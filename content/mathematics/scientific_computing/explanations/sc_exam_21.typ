#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The backward Euler scheme is
$ u_(i,j)^(n+1) - u_(i,j)^n = mu_1 delta_x^2 u_(i,j)^(n+1) + mu_2 delta_y^2 u_(i,j)^(n+1). $
Taking the 2D discrete Fourier transform (with $cal(F)(delta_x^2 u) = -4 sin^2 (xi / 2) hat(u)$ and $cal(F)(delta_y^2 u) = -4 sin^2 (eta / 2) hat(u)$) yields
$ (1 + 4 mu_1 sin^2 (xi / 2) + 4 mu_2 sin^2 (eta / 2)) hat(u)^(n+1) = hat(u)^n. $
Solving for $rho = hat(u)^(n+1) / hat(u)^n$:
$ rho(xi, eta) = 1 / (1 + 4 mu_1 sin^2 (xi / 2) + 4 mu_2 sin^2 (eta / 2)). $
