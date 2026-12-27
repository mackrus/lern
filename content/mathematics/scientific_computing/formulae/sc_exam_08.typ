#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Half-grid flux: $F_(i+1/2) = -a_(i+1/2) (u_(i+1) - u_i)/h$
- Matrix entries: $A_(i,i) = a_(i-1/2) + a_(i+1/2)$, $A_(i,i+1) = A_(i+1,i) = -a_(i+1/2)$
- Energy quadratic form: $bold(v)^T A bold(v) = sum_(i=0)^N a_(i+1/2) (v_(i+1) - v_i)^2$
