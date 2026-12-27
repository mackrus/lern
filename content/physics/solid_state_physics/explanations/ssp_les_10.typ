#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The fcc structure factor (conventional cell basis $(0,0,0), (1/2,1/2,0), (1/2,0,1/2), (0,1/2,1/2)$) is:
$ S_(h k l) = f [1 + e^(-i pi (h + k)) + e^(-i pi (h + l)) + e^(-i pi (k + l))]. $

- *$(001)$:* $S_(001) = f [1 + 1 + (-1) + (-1)] = 0$. Physically, the face-centred atoms insert extra planes halfway between the sc $(001)$ planes; waves from these interleaved planes are out of phase by $pi$ ($lambda / 2$ path difference) and destructively interfere.
- *$(111)$:* $S_(111) = f [1 + 1 + 1 + 1] = 4 f$. All four sublattices sit on the same $(111)$ planes and scatter completely in phase, giving intensity $|S|^2 = 16 f^2$.
