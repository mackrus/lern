#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

From the Drude relation $rho = m_e / (n e^2 tau)$:
- At $300 thin "K"$:
  $ tau = m_e / (n e^2 rho) = 2.46 times 10^(-14) thin "s", quad l = v_F tau = 38.6 thin "nm" approx 39 thin "nm". $
- At $77 thin "K"$ ($rho$ is $8.5$ times smaller):
  $ tau = 2.09 times 10^(-13) thin "s", quad l = v_F tau = 328 thin "nm" approx 330 thin "nm". $

At fixed current $I$, $v_d = I / (A n e)$ stays unchanged because a *smaller* electric field $E = rho j$ is needed to drive the same drift velocity when the scattering time $tau$ increases (less phonon scattering at $77 thin "K"$).
