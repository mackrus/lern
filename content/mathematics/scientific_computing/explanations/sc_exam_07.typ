#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Taking the inner product with $u$ and integrating by parts yields
$ 1/2 dif/(dif t) norm(u)_(L^2)^2 = -kappa norm(u_x)_(L^2)^2 + B, quad B = [kappa u u_x + c u u_(x x) - c/2 u_x^2]_0^b. $
Evaluating $B$ for each set (using $c > 0$):
- *Set 1:* $u(0) = u(b) = 0$ forces $u_x (0) = theta_1 u(0) = 0$ for *every* $theta_1 in RR$. Thus $B = -c/2 u_x (b)^2 <= 0$.
- *Set 2:* $u(0) = u(b) = 0$ forces $u_x (b) = 0$, leaving $B = +c/2 u_x (0)^2$. Since e.g. $u(x) = x(b - x)^2$ satisfies all conditions with $u_x (0) = b^2 != 0$, $B > 0$ regardless of $theta_2$ (no admissible $theta_2$).
- *Set 3:* With $u_(x x)(0) = u(b) = 0$ and $kappa u(0) = theta_3 u_x (0)$, we get $B = -c/2 u_x (b)^2 - kappa u(0) u_x (0) + c/2 u_x (0)^2 = -c/2 u_x (b)^2 + (c/2 - theta_3) u_x (0)^2 <= 0$ for all admissible functions iff $theta_3 >= c/2$.
- *Set 4:* With $u(0) = u_(x x)(b) = 0$ and $kappa u(b) = theta_4 u_x (b)$, we get $B = (theta_4 - c/2) u_x (b)^2 + c/2 u_x (0)^2$. Functions with $u_x (b) = 0$ and $u_x (0) != 0$ make $B > 0$ for every $theta_4$ (no admissible $theta_4$).
