#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The geometric structure factor for an fcc lattice (four atoms per conventional cell at $(0,0,0)$, $(1/2,1/2,0)$, $(1/2,0,1/2)$, $(0,1/2,1/2)$) is:
$ S_(h k l) = f [1 + e^(i pi (h + k)) + e^(i pi (h + l)) + e^(i pi (k + l))]. $

This vanishes ($S = 0$, systematic absence) whenever $h, k, l$ have *mixed parity*. Only reflections with $h, k, l$ *all odd* or *all even* give $S = 4 f eq.not 0$.

The three smallest allowed values of $N = h^2 + k^2 + l^2$ are:
1. $N = 3$: $(111)$ (all odd) $arrow.r$ $d = 4.05 / sqrt(3) = 2.338 thin "Å"$ $arrow.r$ $sin theta = 1.54 / (2 times 2.338) = 0.3293$ $arrow.r$ $theta = 19.23 degree$ ($2 theta = 38.45 degree$).
2. $N = 4$: $(200)$ (all even) $arrow.r$ $d = 4.05 / 2 = 2.025 thin "Å"$ $arrow.r$ $sin theta = 1.54 / 4.05 = 0.3802$ $arrow.r$ $theta = 22.35 degree$ ($2 theta = 44.70 degree$).
3. $N = 8$: $(220)$ (all even) $arrow.r$ $d = 4.05 / sqrt(8) = 1.432 thin "Å"$ $arrow.r$ $sin theta = 1.54 / (2 times 1.432) = 0.5378$ $arrow.r$ $theta = 32.53 degree$ ($2 theta = 65.06 degree$).

Reflections such as $(100)$, $(110)$, $(210)$, and $(211)$ are systematically absent because their indices have mixed parity.
