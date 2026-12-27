#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

First compute $mu = (kappa Delta t)/h^2 = (0.5 times 0.125) / 0.25^2 = 0.0625 / 0.0625 = 1$.
At $(0, y_j)$, the centered ghost-point Neumann condition $(u_(1,j)^(n+1) - u_(-1,j)^(n+1))/(2 h) = 0$ gives $u_(-1,j)^(n+1) = u_(1,j)^(n+1)$.
Substituting into the Backward Euler equation $(1 + 4 mu) u_(0,j)^(n+1) - mu (u_(1,j)^(n+1) + u_(-1,j)^(n+1) + u_(0,j+1)^(n+1) + u_(0,j-1)^(n+1)) = u_(0,j)^n$ with $mu = 1$ gives
$ 5 u_(0,j)^(n+1) - 2 u_(1,j)^(n+1) - u_(0,j+1)^(n+1) - u_(0,j-1)^(n+1) = u_(0,j)^n. $
