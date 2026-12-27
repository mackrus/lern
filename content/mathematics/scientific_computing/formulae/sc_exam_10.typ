#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Centered Neumann ghost relation: $(u_(1,j) - u_(-1,j))/(2 h_1) = q(y_j)$
- Five-point negative Laplacian stencil: $(2/h_1^2 + 2/h_2^2) u_(i,j) - (u_(i-1,j) + u_(i+1,j))/h_1^2 - (u_(i,j-1) + u_(i,j+1))/h_2^2 = f_(i,j)$
