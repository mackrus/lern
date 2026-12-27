#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Lax–Wendroff: $u_j^(n+1) = u_j^n - nu/2 (u_(j+1)^n - u_(j-1)^n) + nu^2/2 (u_(j+1)^n - 2 u_j^n + u_(j-1)^n)$
- Stability: $|nu| <= 1$
