#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Two physical effects systematically push the apparent band gap extracted from $ln(n thin T^(-3/2))$ vs. $1 / T$ below the accepted room-temperature value ($0.66$–$0.67 thin "eV"$):

1. *Two-carrier cancellation in $R_H$*: In the mixed/intrinsic transition, both electrons ($n$) and thermally generated holes ($p$) contribute with opposite signs in the two-carrier Hall coefficient:
   $ R_H = (p mu_h^2 - n mu_e^2) / (e (p mu_h + n mu_e)^2). $
   As $p$ grows toward $n$, the numerator $(p mu_h^2 - n mu_e^2)$ shrinks faster than in a pure single-carrier model, causing the apparent density $n_"app" = 1 / (|R_H| e)$ to rise less steeply (flattening the slope of $ln(n_"app" T^(-3/2))$ vs. $1 / T$) and underestimating $E_g$.
2. *The Varshni effect*: Because of lattice thermal expansion and electron–phonon interactions, the semiconductor band gap decreases slightly with temperature ($E_g(T) = E_g(0) - (alpha T^2) / (T + beta)$). An Arrhenius fit over $400$–$500 thin "K"$ samples this smaller high-temperature gap (or its slightly lower linearised intercept/effective value) relative to $300 thin "K"$.

By contrast, sample thickness $t$ is a temperature-independent multiplicative prefactor that shifts only the vertical intercept of $ln(n T^(-3/2))$, not its slope.
