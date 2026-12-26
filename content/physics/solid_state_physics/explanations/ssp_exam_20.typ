#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The Debye cutoff frequency $f_D$ is the maximum phonon frequency supported by the crystal, where the density of states drops to zero. Reading directly from the graph:
$ f_D approx 9.0 thin "THz" = 9.0 times 10^(12) thin "Hz". $

Equating the maximum phonon energy $planck omega_D = h f_D$ to the thermal energy $k_B Theta_D$:
$ Theta_D = (h f_D) / k_B = (6.626 times 10^(-34) times 9.0 times 10^(12)) / (1.381 times 10^(-23)) thin "K" approx 432 thin "K". $

(This matches the experimental Debye temperature of aluminium, $Theta_D approx 428 thin "K"$.)
