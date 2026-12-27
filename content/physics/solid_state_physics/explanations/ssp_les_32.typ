#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

At constant current, $U(T) prop R(T) prop 1 / sigma(T)$. Because $n_i prop T^(3/2) e^(-E_g / (2 k_B T))$ and $mu prop T^(-3/2)$, the $T^(plus.minus 3/2)$ factors cancel:
$ U(T) prop exp(+ E_g / (2 k_B T)) arrow.r.double ln U = "const" + E_g / (2 k_B) (1 / T). $

Linear regression of $ln U$ versus $1 / T$ across all seven points gives slope $m approx 1258 thin "K"$. Therefore:
$ E_g = 2 k_B m = 2 (8.617 times 10^(-5) thin "eV/K") (1258 thin "K") = 0.217 thin "eV" approx 0.22 thin "eV". $
