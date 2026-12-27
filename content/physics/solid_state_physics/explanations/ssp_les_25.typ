#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In 1D, the spacing between allowed $k$-states is $Delta k = 2 pi / L$. Including a factor of $2$ for spin and a factor of $2$ for $+k$ and $-k$ states having the same energy $E$:
$ D(E) dif E = 2_("spin") times 2_(plus.minus k) times L / (2 pi) dif k = (2 L) / pi dif k. $

From $E = (planck^2 k^2) / (2 m_e)$, we have $k = sqrt(2 m_e E) / planck$, so:
$ (dif k) / (dif E) = 1 / 2 sqrt(2 m_e) / planck E^(-1/2). $

Multiplying gives:
$ D(E) = (L / pi) (sqrt(2 m_e) / planck) E^(-1/2). $

Compare dimensions: 1D has $D(E) prop E^(-1/2)$, 2D has $D(E) = "const"$, and 3D has $D(E) prop E^(1/2)$.
