#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Characteristic transform: $W = S^(-1) U$, $A = S D S^(-1)$
- Flux-vector splitting: $A^plus.minus = S D^plus.minus S^(-1)$, $A = A^+ + A^-$, $|A| = A^+ - A^-$
- CFL condition: $(Delta t / h) max_k |lambda_k| <= 1$
