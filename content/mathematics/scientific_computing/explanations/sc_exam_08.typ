#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For $N = 4$, the mesh spacing is $h = 1/(4 + 1) = 0.2$. The interior nodes are $x_i = 0.2 i$ for $i = 1, 2, 3, 4$, and the half-grid points are $x_(i+1/2) = 0.1, 0.3, 0.5, 0.7, 0.9$.

Evaluating $a(x) = 1 + x$ at the half-grid points gives:
$ a_(1/2) = 1.1, quad a_(3/2) = 1.3, quad a_(5/2) = 1.5, quad a_(7/2) = 1.7, quad a_(9/2) = 1.9. $

Multiplying the scheme by $h^2$ gives $-a_(i-1/2) u_(i-1) + (a_(i-1/2) + a_(i+1/2)) u_i - a_(i+1/2) u_(i+1) = h^2 f_i$. Hence the diagonal entries are $alpha_i = a_(i-1/2) + a_(i+1/2)$:
$ alpha_1 = 2.4, quad alpha_2 = 2.8, quad alpha_3 = 3.2, quad alpha_4 = 3.6, $
and the off-diagonal entries are $-a_(3/2) = -1.3$, $-a_(5/2) = -1.5$, $-a_(7/2) = -1.7$.

The matrix is symmetric, and for any nonzero $bold(v)$ (with $v_0 = v_(N+1) = 0$),
$ bold(v)^T A bold(v) = sum_(i=0)^N a_(i+1/2) (v_(i+1) - v_i)^2 > 0, $
so $A$ is symmetric positive definite (SPD).
