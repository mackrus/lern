#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

*Roe flux:* The Roe speed is
$ a_"Roe" (u_L, u_R) = (F(u_R) - F(u_L))/(u_R - u_L) = 1/3 (u_L^2 + u_L u_R + u_R^2) - 1 $
(which smoothly equals $F'(u_L) = u_L^2 - 1$ when $u_L = u_R$). At $(-2, 2)$: $a_"Roe" = (4 - 4 + 4)/3 - 1 = 1/3 > 0$, so
$ hat(F)^"Roe" (-2, 2) = F(-2) = -8/3 + 2 = -2/3. $
(Equivalently, $1/2 (F(-2) + F(2)) - 1/2 |1/3| (2 - (-2)) = 0 - 2/3 = -2/3$.)

*Engquist–Osher flux:* Since $F'(s) = s^2 - 1$ changes sign at $s = plus.minus 1$ (with $F'(s) > 0$ for $|s| > 1$ and $F'(s) < 0$ for $|s| < 1$) and $F(0) = 0$:
- $F^+ (u) = integral_0^u max(s^2 - 1, 0) dif s$: for $u < -1$, $F^+ (u) = -integral_u^(-1) (s^2 - 1) dif s = F(u) - F(-1) = F(u) - 2/3$. Thus $F^+ (-2) = -2/3 - 2/3 = -4/3$.
- $F^- (u) = integral_0^u min(s^2 - 1, 0) dif s$: for $u > 1$, $F^- (u) = integral_0^1 (s^2 - 1) dif s = F(1) = -2/3$. Thus $F^- (2) = -2/3$.

Therefore,
$ hat(F)^"EO" (-2, 2) = F(0) + F^+ (-2) + F^- (2) = 0 - 4/3 - 2/3 = -2. $
