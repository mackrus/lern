#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Multiplying by $h$ and summing from $j = 1$ to $N$:
$ M^(n+1) = M^n - Delta t sum_(j=1)^N (hat(F)_(j+1/2)^n - hat(F)_(j-1/2)^n) = M^n - Delta t (hat(F)_(N+1/2)^n - hat(F)_(1/2)^n). $
Every interior flux telescopes and cancels exactly as long as neighboring cells share the same interface flux, and periodicity sets $hat(F)_(N+1/2)^n = hat(F)_(1/2)^n$. Hence $M^(n+1) = M^n$ regardless of the flux formula, nonlinearity, or step size $Delta t$ (though stability/accuracy still depend on the CFL condition).
