#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Because $F(u) = u(1 - u)$ is strictly concave and $u_L = 0.8 > 0.2 = u_R$, we have $F'(0.8) = -0.6 < 0 < +0.6 = F'(0.2)$: the exact entropy solution is a *transonic rarefaction wave* spanning the sonic point $u = 1/2$.

- *Roe flux:* At the initial jump $(0.8, 0.2)$, $a_"Roe" = 1 - 0.8 - 0.2 = 0$, so $hat(F)^"Roe" (0.8, 0.2) = F(0.8) = F(0.2) = 0.16$. Because the incoming and outgoing fluxes match everywhere, the Roe scheme freezes the initial jump into a nonphysical *stationary discontinuity* (entropy-violating expansion shock).
- *Engquist–Osher flux:* $F^+ (u) = F(u)$ for $u <= 1/2$ and $1/4$ for $u > 1/2$; $F^- (u) = 0$ for $u <= 1/2$ and $F(u) - 1/4$ for $u > 1/2$. Thus $hat(F)^"EO" (0.8, 0.2) = F^+ (0.8) + F^- (0.2) = 0.25 + 0 = 0.25$, which properly resolves the transonic rarefaction wave.
