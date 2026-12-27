#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Expanding $u(x_j plus.minus h)$ about $x_j$:
$ u(x_j + h) = u + h u' + h^2/2 u'' + h^3/6 u^((3)) + h^4/24 u^((4)) + cal(O)(h^5), $
$ u(x_j - h) = u - h u' + h^2/2 u'' - h^3/6 u^((3)) + h^4/24 u^((4)) + cal(O)(h^5). $
Subtracting cancels all even-order terms:
$ u(x_j + h) - u(x_j - h) = 2 h u' + h^3/3 u^((3)) + cal(O)(h^5). $
Dividing by $2 h$ gives $u'(x_j) + h^2/6 u^((3))(x_j) + cal(O)(h^4)$, confirming second-order accuracy.
