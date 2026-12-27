#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In an ideal hcp crystal, three atoms in the basal plane form an equilateral triangle of side $a$, and the atom in the next layer (height $c / 2$ above the plane) sits directly above the centroid of that triangle at distance $a$ from each of the three vertices.

The distance from a vertex to the centroid is $r_c = a / sqrt(3)$. By the Pythagorean theorem:
$ (c / 2)^2 + (a / sqrt(3))^2 = a^2 arrow.r.double c^2 / 4 = 2 / 3 a^2 arrow.r.double c / a = sqrt(8 / 3) approx 1.633. $

Noble-gas crystals like He ($1.633$) match the spherical hard-sphere model almost exactly. In metals, directional electronic/bonding effects break spherical symmetry: Mg ($1.623$) is close to ideal, Ti ($1.586$) is compressed along $c$, and Zn ($1.861$) is strongly elongated along $c$.
