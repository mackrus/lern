#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Left-multiplying $U_t + S D S^(-1) U_x = 0$ by $S^(-1)$ and setting $W = S^(-1) U$ gives $W_t + D W_x = 0$, i.e. $m$ decoupled scalar advection equations $(w_k)_t + lambda_k (w_k)_x = 0$ with exact solutions $w_k (x, t) = w_k^0 (x - lambda_k t)$. Thus the eigenvalues $lambda_k$ are the characteristic wave speeds.

- At $x = a$, characteristics with $lambda_k > 0$ enter the domain (inflow), so prescribe one BC for each $lambda_k > 0$.
- At $x = b$, characteristics with $lambda_k < 0$ enter the domain (inflow), so prescribe one BC for each $lambda_k < 0$.

Upwinding each scalar equation uses backward difference $Delta_-$ when $lambda_k > 0$ and forward difference $Delta_+$ when $lambda_k < 0$:
$ W_j^(n+1) = W_j^n - (Delta t)/h (D^+ Delta_- W_j^n + D^- Delta_+ W_j^n), $
where $D^+ = max(D, 0)$, $D^- = min(D, 0)$. Multiplying by $S$ yields $U_j^(n+1) = U_j^n - (Delta t)/h (A^+ Delta_- U_j^n + A^- Delta_+ U_j^n)$, stable under $(Delta t / h) max_k |lambda_k| <= 1$.
