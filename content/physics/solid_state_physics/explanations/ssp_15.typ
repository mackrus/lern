#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In the intrinsic regime, the thermally excited electron-hole pair concentration obeys:
$ n_i(T) = sqrt(N_c N_v) exp(-E_g / (2 k_B T)) = C thin T^(3/2) exp(-E_g / (2 k_B T)), $
where the effective densities of states $N_c$ and $N_v$ each scale as $T^(3/2)$.

Dividing by $T^(3/2)$ and taking the natural logarithm yields a linear equation in $1 / T$:
$ ln(n thin T^(-3/2)) = ln C - (E_g) / (2 k_B) dot 1 / T. $

Thus the slope of $ln(n thin T^(-3/2))$ versus $1 / T$ is $m = -E_g / (2 k_B)$. Solving for $E_g$:
$ E_g = -2 k_B m = -2 (8.617 times 10^(-5) thin "eV/K")(-3850 thin "K") approx 0.664 thin "eV" approx 0.66 thin "eV". $

Common pitfalls:
- Forgetting the factor of $2$ in the denominator of $E_g / (2 k_B T)$ (from $n p = n_i^2$) gives $0.33 thin "eV"$.
- Multiplying by $4$ instead of $2$ gives $1.33 thin "eV"$.
