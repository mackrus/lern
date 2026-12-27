#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Interior telescoping sum: $sum_(j=1)^(M-1) delta^2 u_j^n = (u_M^n - u_(M-1)^n) - (u_1^n - u_0^n)$
- Discrete trapezoidal heat: $H^n = h [1/2 u_0^n + sum_(j=1)^(M-1) u_j^n + 1/2 u_M^n]$
