#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The global Lax–Friedrichs parameter is
$ alpha = max_(u in [-1, 2]) |F'(u)| = max_(u in [-1, 2]) |u^3| = |2^3| = 8. $
In split form, the FVM update is
$ overline(u)_j^(n+1) = [1 - (alpha Delta t)/h] overline(u)_j^n + (Delta t)/h [F^+ (overline(u)_(j-1)^n) - F^+ (overline(u)_j^n)] + (Delta t)/h [F^- (overline(u)_j^n) - F^- (overline(u)_(j+1)^n)] + dots $
Because the monotone scheme preserves the maximum principle when $(alpha Delta t)/h <= 1$ (equivalently $1 - (alpha Delta t)/h >= 0$), we need
$ Delta t <= h / alpha = h / 8. $
