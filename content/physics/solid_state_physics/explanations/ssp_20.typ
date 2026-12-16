#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For a given family of lattice planes with fixed spacing $d$, differentiating Bragg's law $2 d sin theta = lambda$ with respect to $lambda$ and $theta$ gives:
$ 2 d cos theta thin Delta theta = Delta lambda. $

Solving for the angular separation in $2 theta$ and substituting $2 d = lambda / (sin theta)$:
$ Delta(2 theta) = 2 Delta theta = (Delta lambda) / (d cos theta) = 2 (Delta lambda) / lambda dot (sin theta) / (cos theta) = 2 (Delta lambda) / lambda tan theta. $

Because $tan theta$ grows monotonically on $(0 degree, 90 degree)$, the $K alpha_1$ and $K alpha_2$ peaks split further apart at higher diffraction angles. (By contrast, $cot theta$ decreases toward $0$ as $theta -> 90 degree$, and high-angle reflections correspond to *smaller* $d$-spacings, not larger ones.)
