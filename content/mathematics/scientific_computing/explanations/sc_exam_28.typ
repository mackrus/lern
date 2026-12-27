#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Substituting $u_j^n = rho^n e^(i j xi)$ gives $rho(xi) = 1 - i nu sin xi$. Therefore,
$ |rho(xi)|^2 = 1 + nu^2 sin^2 xi. $
For any fixed $nu != 0$, every Fourier mode with $sin xi != 0$ has $|rho(xi)| > 1$, so the scheme is unconditionally unstable (despite satisfying the geometric CFL condition for $|nu| <= 1$).
