#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

For Burgers' flux $F(u) = u^2 / 2$, $F''(u) = 1 > 0$ (strictly convex), so both downward jumps ($2 > 1$ and $1 > 0$) produce shocks. The Rankine–Hugoniot speed is $S = (u_L + u_R)/2$:
- Left shock from $(0, 0)$ joining $(2, 1)$: $S_1 = (2 + 1)/2 = 1.5$, trajectory $s_1 (t) = 1.5 t$.
- Right shock from $(1, 0)$ joining $(1, 0)$: $S_2 = (1 + 0)/2 = 0.5$, trajectory $s_2 (t) = 1 + 0.5 t$.

They collide when $s_1 (t^*) = s_2 (t^*)$: $1.5 t^* = 1 + 0.5 t^* arrow.r t^* = 1$ and $x^* = 1.5$.

For $t >= 1$, the middle state $u = 1$ disappears and the merged shock joins outer states $(u_L, u_R) = (2, 0)$ with speed $S_3 = (2 + 0)/2 = 1$:
$ s_3 (t) = x^* + S_3 (t - t^*) = 1.5 + 1 dot (t - 1) = t + 0.5. $
