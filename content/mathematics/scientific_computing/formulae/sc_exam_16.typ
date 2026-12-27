#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- FTCS interior update: $u_j^(n+1) = mu u_(j-1)^n + (1 - 2 mu) u_j^n + mu u_(j+1)^n$, $mu = Delta t / h^2$
- DMP requirement (homogeneous part): all coefficients $>= 0$ and sum $<= 1$
