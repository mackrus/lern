#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Backward Euler uses a first-order backward time quotient $(u_j^(n+1) - u_j^n)/Delta t = u_t (t_(n+1)) + cal(O)(Delta t)$, so it is first-order accurate in time. Its amplification factor is $rho(xi) = 1 / (1 + 4 mu sin^2 (xi / 2)) in (0, 1]$ for all $mu >= 0$, so it is unconditionally stable.
