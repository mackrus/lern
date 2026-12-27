#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Regrouping terms in $hat(F)^"LF" (u_L, u_R)$ by $u_L$ and $u_R$ gives
$ hat(F)^"LF" (u_L, u_R) = 1/2 (F(u_L) + alpha u_L) + 1/2 (F(u_R) - alpha u_R) = F^+ (u_L) + F^- (u_R). $
Notice $F^+ (u) + F^- (u) = F(u)$ (consistency). Differentiating and using $alpha >= |F'(u)|$:
$ (F^+)'(u) = 1/2 (F'(u) + alpha) >= 0, quad (F^-)'(u) = 1/2 (F'(u) - alpha) <= 0. $
Thus $hat(F)^"LF"$ is non-decreasing in $u_L$ and non-increasing in $u_R$ (a monotone numerical flux).
