#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

With $N = 200$, $h = 2/200 = 0.01$, so $x = 0.22$ is grid index $j = (0.22 - (-1))/0.01 = 122$. With $Delta t = 0.004$, $T = 0.5$ takes $0.5 / 0.004 = 125$ time steps.

Physically, the Gaussian pulse centered at $x = -0.5$ moves rapidly at speed $2$ until entering the deceleration zone $[-0.2, 0]$ (at $t approx 0.15$), slows smoothly down to speed $1$, and enters $x >= 0$ with its peak compressed near $x approx 0.22$ by $t = 0.5$. Because the scheme is Lax–Wendroff (second-order, low dissipation), the pulse retains most of its unit amplitude, giving $u_(122)^(125) approx 0.84727 approx 0.8473$ (compared with the much more diffusive first-order upwind method).
