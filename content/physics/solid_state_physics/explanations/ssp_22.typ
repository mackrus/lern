#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In the Drude model, $rho = (m^*) / (n e^2 tau)$. Assuming $m^*$ and $n$ are constant, the momentum relaxation time is inversely proportional to resistivity ($tau prop 1 / rho$):
$ (tau_ell(250 degree"C")) / (tau(20 degree"C")) = (rho(20 degree"C")) / (rho_ell(250 degree"C")) = (11.50 thin mu Omega dot "cm") / (30.18 thin mu Omega dot "cm") approx 0.381. $

Common pitfalls:
- Computing $20.46 / 30.18 = 0.678$ gives $tau_ell(250 degree"C") / tau_s(250 degree"C")$ (relative to the extrapolated solid at $250 degree"C"$, not relative to $20 degree"C"$).
- Inverting the ratio ($30.18 / 11.50$) gives $2.62$.
- Computing $20.46 / 11.50$ gives $1.78$.
