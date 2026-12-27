#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
*Key Formulae:*
- Centered first difference: $(u(x + h) - u(x - h))/(2 h) = u'(x) + h^2/6 u^((3))(x) + cal(O)(h^4)$
- Centered second difference: $(u(x + h) - 2 u(x) + u(x - h))/h^2 = u''(x) + h^2/12 u^((4))(x) + cal(O)(h^4)$
