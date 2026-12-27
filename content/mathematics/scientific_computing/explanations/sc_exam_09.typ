#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Using central differences on $-a u'' - a' u' = f$ produces east coefficient $-a_j / h^2 - a'_j / (2 h)$ and west coefficient $-a_j / h^2 + a'_j / (2 h)$, which are generally unequal and nonsymmetric. In contrast, the staggered-flux form uses a single shared interface value $a_(j+1/2)$ between cells $j$ and $j+1$, so it:
1. Avoids differentiating $a(x)$ (works even for rough or piecewise-constant $a(x)$),
2. Preserves the symmetric positive definite (SPD) structure and M-matrix / discrete maximum principle property, and
3. Guarantees exact discrete flux conservation across adjacent interfaces.
