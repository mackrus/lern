#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

Because the tin sample is held inside a fixed quartz/ceramic capillary or holder, its geometric factor $L / A$ is treated as constant across temperature, so resistance scales directly with resistivity:
$ (rho(T)) / (rho(T_0)) = (R(T)) / (R(T_0)). $

Using the room-temperature reference resistivity $rho(20 degree"C") = 11.50 thin mu Omega dot "cm"$ to calibrate out the unknown geometric factor:
$ rho(250 degree"C") = rho(20 degree"C") dot (R(250 degree"C")) / (R(20 degree"C")) = 11.50 thin mu Omega dot "cm" times (496.18 thin mu Omega) / (189.05 thin mu Omega) approx 30.18 thin mu Omega dot "cm". $

Common pitfall: inverting the resistance ratio ($189.05 / 496.18$) gives $4.38 thin mu Omega dot "cm"$.
