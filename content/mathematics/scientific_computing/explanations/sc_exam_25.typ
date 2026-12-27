#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Taking the 2D Fourier transform gives
$ rho(xi, eta) = 1 - r - 4 mu_1 sin^2 (xi / 2) - 4 mu_2 sin^2 (eta / 2) - i (nu_1 sin xi + nu_2 sin eta), $
so $|rho|^2 = [1 - r - 4 mu_1 sin^2 (xi/2) - 4 mu_2 sin^2 (eta/2)]^2 + (nu_1 sin xi + nu_2 sin eta)^2$.

If all five stencil coefficients $c_k >= 0$ and sum to $1 - r <= 1$, then by the triangle inequality $|rho| <= sum |c_k| = sum c_k = 1 - r <= 1$, so nonnegativity is *sufficient*. It is *not necessary*: for example, $mu_1 = mu_2 = 0.1$, $nu_1 = 0.3$, $nu_2 = 0$, $r = 0.2$ gives east coefficient $mu_1 - nu_1/2 = -0.05 < 0$, yet $|rho(xi, eta)|^2 <= 0.64 < 1$ for all $(xi, eta)$.
