#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The reciprocal lattice of a 2D rectangular lattice with real-space constants $a_1 = a$ and $a_2 = 2 a$ is also rectangular, with basis vector lengths:
$ b_1 = (2 pi) / a, quad b_2 = (2 pi) / (2 a) = pi / a. $

The first Brillouin zone is the rectangle bounded by the perpendicular bisectors of $plus.minus bold(b)_1$ and $plus.minus bold(b)_2$:
$ |k_x| <= b_1 / 2 = pi / a, quad |k_y| <= b_2 / 2 = pi / (2 a). $

The distance from the centre $(0, 0)$ to any corner $(plus.minus pi / a, plus.minus pi / (2 a))$ is therefore:
$ k_("corner") = sqrt((pi / a)^2 + (pi / (2 a))^2) = pi / a sqrt(1 + 1 / 4) = (sqrt(5) pi) / (2 a). $
