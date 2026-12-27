#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- $L^2$ inner product: $(u, v) = integral_0^b u(x) v(x) dif x$, $norm(u)_(L^2)^2 = (u, u)$
- Time derivative identity: $(u, u_t) = 1/2 dif/(dif t) norm(u)_(L^2)^2$
- Integration by parts: $integral_0^b u u_(x x) dif x = [u u_x]_0^b - integral_0^b u_x^2 dif x$
- Skew-symmetric identity: $integral_0^b u u_x dif x = [u^2 / 2]_0^b$
