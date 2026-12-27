#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In the Ewald construction for a 2D surface, the first non-specular diffracted beam appears when the Ewald sphere (radius $k_0 = |bold(k)_0|$) just touches the nearest reciprocal-lattice rods at distance $g_(10) = (2 pi) / a_s$ from the origin:
$ k_0 >= g_(10) = (2 pi) / a_s = (2 pi) / (2.553 times 10^(-10) thin "m") = 2.461 times 10^(10) thin "m"^(-1). $

Converting to kinetic energy for a free electron:
$ E_c = (planck^2 k_0^2) / (2 m_e) = ((1.055 times 10^(-34) times 2.461 times 10^(10))^2) / (2 times 9.109 times 10^(-31) times 1.602 times 10^(-19)) thin "eV" approx 23.1 thin "eV". $

(Because the rods are continuous along $k_z$, once $k_0 > g_(10)$ diffraction spots exist for *every* wavelength and incident angle.)
