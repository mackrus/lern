#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The characteristic speed is $F'(u) = 1 - 2 u$. Since $F''(u) = -2 < 0$, $F$ is strictly concave. Because $u_L < u_R$, we have $F'(u_L) = 1 - 2 u_L > 1 - 2 u_R = F'(u_R)$: characteristics on the left travel faster than those on the right and collide, forming an entropy-satisfying *shock wave*.

By the Rankine–Hugoniot condition, the shock speed is
$ S = (F(u_R) - F(u_L)) / (u_R - u_L) = ((u_R - u_R^2) - (u_L - u_L^2)) / (u_R - u_L) = 1 - u_L - u_R. $
