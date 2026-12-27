#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The leapfrog update is
$ u_j^(n+1) = u_j^(n-1) + mu (u_(j+1)^n - 2 u_j^n + u_(j-1)^n), $
so computing $u_j^(n+1)$ (red) uses the four blue nodes: $(j, n-1)$ at time level $n - 1$, and $(j-1, n), (j, n), (j+1, n)$ at time level $n$. That is Stencil (C). (Note: Stencil (A) is FTCS, Stencil (B) is DuFort–Frankel-like without the center $n$ node, and Stencil (D) evaluates the spatial difference at level $n-1$.)
