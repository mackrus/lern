#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For a second-order PDE $a u_(x x) + 2 b u_(x y) + c u_(y y) + "lower-order terms" = 0$, compute the discriminant $delta = b^2 - a c$: elliptic if $delta < 0$, parabolic if $delta = 0$, hyperbolic if $delta > 0$.
1. Here $a = 1$, $b = 2$, $c = 3$, so $delta = 2^2 - 1 dot 3 = 1 > 0$ $arrow.r$ *hyperbolic*.
2. Here $a = 1$, $b = 1$, $c = 1$, so $delta = 1^2 - 1 dot 1 = 0$ $arrow.r$ *parabolic*.
