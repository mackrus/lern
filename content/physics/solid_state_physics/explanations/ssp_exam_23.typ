#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

From the Fermi energy $E_F = 11.63 thin "eV" = 1.863 times 10^(-18) thin "J"$, find the Fermi velocity $v_F$ and Fermi wave vector $k_F$:
$ v_F = sqrt((2 E_F) / m_e) = sqrt((2 times 1.863 times 10^(-18)) / (9.109 times 10^(-31))) = 2.023 times 10^6 thin "m/s". $
$ k_F = (m_e v_F) / planck = 1.747 times 10^(10) thin "m"^(-1). $

The corresponding free-electron density is:
$ n = (k_F^3) / (3 pi^2) = 1.801 times 10^(29) thin "m"^(-3). $

Using the Drude conductivity relation $sigma = (n e^2 tau) / m_e$, the relaxation time is:
$ tau = (m_e sigma) / (n e^2) = (9.109 times 10^(-31) times 3 times 10^7) / (1.801 times 10^(29) times (1.602 times 10^(-19))^2) = 5.91 times 10^(-15) thin "s". $

Finally, the mean free path is:
$ l = v_F tau = (2.023 times 10^6 thin "m/s")(5.91 times 10^(-15) thin "s") = 1.195 times 10^(-8) thin "m" = 11.95 thin "nm". $
