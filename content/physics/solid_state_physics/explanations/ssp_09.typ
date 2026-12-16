#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

First extrapolate the solid-state linear resistivity model from $T_0 = 20 degree"C"$ to $T = 250 degree"C"$:
$ rho_s(250 degree"C") = 1.15 times 10^(-7) thin [1 + 4.2 times 10^(-3) (250 - 20)] = 1.15 times 10^(-7) times 1.966 = 2.26 times 10^(-7) thin Omega dot "m". $

In the Drude model, resistivity is $rho = (m^*) / (n e^2 tau)$. Assuming $m^*$ and $n$ remain constant across melting, $rho prop 1 / tau$, so:
$ tau_ell / tau_s = (rho_s(250 degree"C")) / (rho_ell(250 degree"C")) = (2.26 times 10^(-7)) / (4.80 times 10^(-7)) approx 0.47. $

Thus, the momentum relaxation time in liquid tin is roughly half that of the extrapolated crystalline solid at the same temperature, because loss of long-range periodic order strongly increases electron scattering.

Common pitfalls:
- Inverting the ratio ($rho_ell / rho_s$) gives $2.12$.
- Comparing $rho(20 degree"C")$ directly to $rho_ell(250 degree"C")$ without extrapolating to $250 degree"C"$ gives $0.24$ (or $4.17$ if inverted).
