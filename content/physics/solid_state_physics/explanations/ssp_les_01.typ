#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The atomic packing fraction (APF) is $(Z dot (4 / 3) pi R^3) / a^3$, where $Z$ is the number of atoms in the conventional cubic cell of side $a$ and $R$ is the hard-sphere radius:

- *sc:* $Z = 1$, atoms touch along the edge ($2 R = a arrow.r.double R = a / 2$):
  $ "APF" = (4 / 3 pi (a / 2)^3) / a^3 = pi / 6 approx 0.524. $
- *bcc:* $Z = 2$, atoms touch along the body diagonal ($4 R = sqrt(3) thin a$):
  $ "APF" = (2 dot 4 / 3 pi (sqrt(3) a / 4)^3) / a^3 = (sqrt(3) pi) / 8 approx 0.680. $
- *fcc:* $Z = 4$, atoms touch along the face diagonal ($4 R = sqrt(2) thin a$):
  $ "APF" = (4 dot 4 / 3 pi (sqrt(2) a / 4)^3) / a^3 = (sqrt(2) pi) / 6 approx 0.740. $
- *Diamond:* $Z = 8$, nearest neighbours lie at $(1 / 4, 1 / 4, 1 / 4) a$ ($2 R = (sqrt(3) / 4) a arrow.r.double R = (sqrt(3) / 8) a$):
  $ "APF" = (8 dot 4 / 3 pi (sqrt(3) a / 8)^3) / a^3 = (sqrt(3) pi) / 16 approx 0.340. $
