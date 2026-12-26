#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In a three-dimensional electrical insulator, only lattice vibrations (phonons) contribute to the heat capacity:

- *Region I (low temperature, $T << Theta_D$):* Only long-wavelength acoustic phonons are thermally excited, leading to $C_V prop T^3$, known as the *Debye $T^3$ law*:
  $ C_V = (12 pi^4) / 5 R (T / Theta_D)^3. $
- *Region II (high temperature, $T >> Theta_D$):* All $3 N$ vibrational modes are fully excited, each contributing $k_B$ by classical equipartition, so the molar heat capacity approaches a constant plateau $C_V = 3 R$ (per mole of atoms), known as the *Dulong–Petit law*.

(A linear $gamma T$ electronic term is absent because an insulator has no conduction electrons at the Fermi level.)
