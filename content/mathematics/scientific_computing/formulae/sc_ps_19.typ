#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Cell average: $overline(u)_j (t) = 1/h_j integral_(x_(j-1/2))^(x_(j+1/2)) u(x, t) dif x$
- Forward Euler FVM: $overline(u)_j^(n+1) = overline(u)_j^n - (Delta t)/h_j (hat(F)_(j+1/2)^n - hat(F)_(j-1/2)^n)$
