#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Let $mu = Delta t / h^2$. At interior points $j >= 1$, $u_j^(n+1) = mu u_(j-1)^n + (1 - 2 mu) u_j^n + mu u_(j+1)^n$, requiring $mu <= 1/2$, i.e. $Delta t <= h^2 / 2$.

- *Case I:* $-(u_1^n - u_0^n)/h + alpha u_0^n = g(t_n)$ gives $u_0^n = (1/(1 + alpha h)) u_1^n + (h/(1 + alpha h)) g(t_n)$. Substituting into node $j = 1$ yields
$ u_1^(n+1) = (1 - 2 mu + mu / (1 + alpha h)) u_1^n + mu u_2^n + (mu h / (1 + alpha h)) g(t_n). $
For $mu <= 1/2$, both homogeneous coefficients are nonnegative and sum to $1 - mu alpha h / (1 + alpha h) <= 1$. No extra restriction is needed: $Delta t <= h^2 / 2$.

- *Case II:* $-(u_1^n - u_(-1)^n)/(2 h) + alpha u_0^n = g(t_n)$ gives $u_(-1)^n = u_1^n - 2 alpha h u_0^n + 2 h g(t_n)$. Substituting into the FTCS update at $j = 0$ yields
$ u_0^(n+1) = [1 - 2 mu (1 + alpha h)] u_0^n + 2 mu u_1^n + 2 mu h g(t_n). $
Nonnegativity of the center coefficient requires $1 - 2 mu (1 + alpha h) >= 0$, i.e.
$ Delta t <= h^2 / (2(1 + alpha h)). $
The homogeneous coefficients sum to $1 - 2 mu alpha h <= 1$.
