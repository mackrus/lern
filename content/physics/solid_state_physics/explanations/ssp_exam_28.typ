#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

By *Matthiessen's rule*, the scattering rates from independent mechanisms add, so the total resistivity of a metal is:
$ rho(T) = rho_0 + rho_("ph")(T). $

- *At low temperatures ($T arrow.r 0$):* Lattice vibrations (phonons) are frozen out, so resistivity approaches a temperature-independent residual value $rho_0$ caused by electron scattering from *impurities and crystal defects* (vacancies, dislocations, grain boundaries).
- *At high temperatures:* The number of thermally excited phonons grows linearly with $T$, so *electron–phonon scattering* dominates and causes $rho(T)$ to rise approximately linearly with temperature ($rho prop T$).
