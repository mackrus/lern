#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

The normal to the $(200)$ planes points along the $[100]$ direction (unit vector $hat(n) = (1, 0, 0)$). The incident beam travels along $[111]$ (unit vector $hat(k) = (1, 1, 1) / sqrt(3)$).

The Bragg angle $theta$ is the *grazing* angle between the incident beam and the reflecting plane, so it is the complement of the angle $phi$ between the incident beam and the plane normal:
$ sin theta = cos phi = |hat(k) dot hat(n)| = |(1, 1, 1) / sqrt(3) dot (1, 0, 0)| = 1 / sqrt(3) quad (theta approx 35.26 degree). $

The spacing of the $(200)$ planes is:
$ d_(200) = a / sqrt(2^2 + 0^2 + 0^2) = a / 2 = 1.805 thin "Å". $

From Bragg's law (first order, $n = 1$):
$ lambda = 2 d_(200) sin theta = 2 (a / 2) (1 / sqrt(3)) = a / sqrt(3) = (3.61 thin "Å") / sqrt(3) = 2.084 thin "Å" approx 2.08 thin "Å". $

This lies within the $1$–$20 thin "Å"$ band, whereas higher orders ($lambda / n$) for $n = 2$ give $1.04 thin "Å"$ (a $(400)$ reflection, not $(200)$).
