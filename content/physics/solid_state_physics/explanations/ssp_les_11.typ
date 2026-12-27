#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

By the convolution property, the diamond structure factor factors into the fcc lattice factor times the two-atom basis factor:
$ S_(h k l) = S_("fcc") dot [1 + e^(-i (pi / 2)(h + k + l))]. $

- Mixed-parity $(h k l)$ vanish because $S_("fcc") = 0$.
- When $h, k, l$ are *all odd*, $h + k + l$ is odd, so $1 + e^(-i (pi / 2)(h + k + l)) = 1 plus.minus i eq.not 0$ ($|S| = 4 sqrt(2) f$, *allowed*, e.g. $(111), (311)$).
- When $h, k, l$ are *all even*:
  - If $h + k + l = 4 n$: $1 + e^(-i 2 pi n) = 2$ ($S = 8 f$, *allowed*, e.g. $(220), (400)$).
  - If $h + k + l = 4 n + 2$: $1 + e^(-i pi) = 0$ (*forbidden*, e.g. $(200), (222)$).
