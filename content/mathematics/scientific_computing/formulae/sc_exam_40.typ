#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Rusanov flux: $hat(F)^"LLF" (u_L, u_R) = (u_L^3 + u_R^3)/6 - alpha_"loc"/2 (u_R - u_L)$, $alpha_"loc" = max_(s in I(u_L, u_R)) |F'(s)|$
- Initial mass: $M^0 = integral_0^1 u(x, 0) dif x$
