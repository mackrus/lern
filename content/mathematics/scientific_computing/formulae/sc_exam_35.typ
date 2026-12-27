#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Roe flux: $hat(F)^"Roe" (u_L, u_R) = (F(u_L) + F(u_R))/2 - |a_"Roe"|/2 (u_R - u_L)$
- Engquist–Osher flux: $hat(F)^"EO" (u_L, u_R) = F(0) + F^+ (u_L) + F^- (u_R)$, $F^plus.minus (u) = integral_0^u (F'(s) plus.minus |F'(s)|)/2 dif s$
