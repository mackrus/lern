#import "/content/template.typ": *
#set page(width: i_width, height: auto, margin: i_margin)
#set text(size: i_size)
Explanation:

In an intrinsic semiconductor ($n = p$), equating $N_c e^((E_F - E_g) / (k_B T)) = N_v e^(-E_F / (k_B T))$ yields:
$ E_F = E_g / 2 + 3 / 4 k_B T ln(m_h^* / m_e^*). $

- At $T = 300 thin "K"$ ($k_B T = 0.02585 thin "eV"$):
  $ E_F = 1.35 / 2 + 0.75 (0.02585) ln(0.60 / 0.077) = 0.675 + 0.040 = 0.715 thin "eV" approx 0.72 thin "eV". $
- At $T = 0 thin "K"$ (assuming constant $E_g$), the thermal term vanishes, so $E_F$ sits exactly at mid-gap: $E_F = E_g / 2 = 0.675 thin "eV"$.

(Because $m_h^* > m_e^*$, $N_v > N_c$, so $E_F$ shifts slightly upward toward the conduction band at finite $T$ to keep $n = p$.)
