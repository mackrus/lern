#set text(size: 20pt)
*Solution Steps Walkthrough:*

1. Multiply the FVM update by the cell width $h$ and sum over all $N$ cells.
2. Cancel adjacent interior interface fluxes via telescoping.
3. Apply the periodic identification $hat(F)_(N+1/2)^n = hat(F)_(1/2)^n$.
