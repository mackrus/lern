#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The rock-salt ($"NaCl"$) structure consists of an fcc lattice with a two-ion basis: cation at $(0, 0, 0)$ and anion at $(1 / 2, 0, 0)$. Its structure factor is:
$ S_(h k l) = S_("fcc") [f_+ + f_- e^(-i pi h)] = 4 [f_+ + (-1)^h f_-] $
(for unmixed parity; $0$ for mixed parity).

- *$(110)$ is missing in both:* mixed parity ($1, 1, 0$) is always forbidden by the fcc lattice factor.
- *$(111)$ (all odd):* $S_(111) = 4 (f_+ - f_-)$. Because $"K"^+$ and $"Cl"^-$ both have $18$ electrons (isoelectronic, argon configuration), $f_("K"^+) approx f_("Cl"^-)$ so $S_(111) approx 0$ in $"KCl"$. In $"KBr"$, $"Br"^-$ has $36$ electrons ($f_("Br"^-) > f_("K"^+)$), so $(111)$ appears.
- *$(111)$ vs $(200)$ in $"KBr"$:* For $(200)$ (all even), $S_(200) = 4 (f_+ + f_-)$, so $I_(200) prop (f_+ + f_-)^2 >> (f_+ - f_-)^2 prop I_(111)$.
