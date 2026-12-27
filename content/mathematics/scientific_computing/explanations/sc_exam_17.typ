#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Rewriting the heat equation as $u_t + F_x = 0$ with flux $F = -kappa u_x$ and discrete interface flux $F_(j+1/2)^n = -kappa (u_(j+1)^n - u_j^n) / h$:
- At interior node $j in {1, dots, M-1}$ (control volume width $h$): $h (u_j^(n+1) - u_j^n) = Delta t (F_(j-1/2)^n - F_(j+1/2)^n)$.
- At left boundary node $j = 0$ (half control volume width $h/2$): $(h/2)(u_0^(n+1) - u_0^n) = -Delta t F_(1/2)^n$.
- At right boundary node $j = M$ (half control volume width $h/2$): $(h/2)(u_M^(n+1) - u_M^n) = Delta t F_(M-1/2)^n$.

Summing all equations cancels every interior flux exactly, yielding $H^(n+1) - H^n = 0$. Using equal weights $1$ at endpoints would spoil the factor-of-2 cancellation with the ghost-point boundary updates. (Constant temperatures are preserved independently because each row's weights sum to $1$.)
