#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

First compute the Hall coefficient in SI base units:
$ R_H = (U_H thin t) / (I thin B) = ((-0.0428 thin "V")(0.001 thin "m")) / ((0.020 thin "A")(0.250 thin "T")) = -8.56 times 10^(-3) thin "m"^3 / "C". $

Convert from $"m"^3 / "C"$ to $"cm"^3 / "C"$ using $1 thin "m"^3 = (100 thin "cm")^3 = 10^6 thin "cm"^3$:
$ R_H = -8.56 times 10^(-3) times 10^6 thin "cm"^3 / "C" = -8560 thin "cm"^3 / "C". $

The single-carrier concentration in SI units is:
$ n = 1 / (|R_H| thin e) = 1 / ((8.56 times 10^(-3) thin "m"^3 / "C")(1.602 times 10^(-19) thin "C")) = 7.29 times 10^(20) thin "m"^(-3). $

Converting to $"cm"^(-3)$ ($1 thin "m"^(-3) = 10^(-6) thin "cm"^(-3)$):
$ n = 7.29 times 10^(20) times 10^(-6) thin "cm"^(-3) = 7.29 times 10^(14) thin "cm"^(-3). $
