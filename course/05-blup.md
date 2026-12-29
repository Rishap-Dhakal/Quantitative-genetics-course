# 5. Breeding values and BLUP

*Goal: build the mixed model equations and explain what each part does.*

## From index to BLUP

A selection index finds weights $b = P^{-1}g$ and assumes the means are known. BLUP estimates the fixed effects and predicts the breeding values together, using all relatives.

```math
y = Xb + Zu + e,\qquad u\sim N(0, A\sigma^2_A),\quad e\sim N(0, I\sigma^2_e)
```

**Henderson's mixed model equations**, with $\lambda=\sigma^2_e/\sigma^2_A = (1-h^2)/h^2$:

```math
\begin{bmatrix} X'X & X'Z\\ Z'X & Z'Z + A^{-1}\lambda\end{bmatrix}\begin{bmatrix}\hat b\\ \hat u\end{bmatrix} = \begin{bmatrix}X'y\\ Z'y\end{bmatrix}
```

Without $A^{-1}\lambda$ these are ordinary least squares equations. That single term adds the shrinkage **and** the family information.

## The relationship matrix

- $a_{ii} = 1+F_i$; $a_{ij} = \tfrac12(a_{j,\text{sire}} + a_{j,\text{dam}})$ for $i$ younger than $j$.
- $A^{-1}$ can be written straight from the pedigree. For each animal add $1/d_i$ to its own diagonal, $-\tfrac{1}{2d_i}$ to each animal–parent cell, and $\tfrac{1}{4d_i}$ among parents.
- Ignoring inbreeding, $1/d_i$ is **2** with both parents known, **4/3** with one, **1** with none.

This is why national evaluations with millions of animals are possible: $A^{-1}$ is almost all zeros.

<!--viz:amatrix-->
![Relationship matrix beside its sparse inverse](../img/amatrix.png)

**Look for this:** $A$ is dense because most animals are related. $A^{-1}$ links an animal only with its parents, its progeny and its mates.

## Worked example

Eight animals, five with records, $h^2=1/3$ so $\lambda=2$. This is the well-known small textbook data set used by Mrode; it lets you check your code.

| Animal | Record | EBV | Accuracy |
|---|---|---|---|
| 1 | none | 0.098 | 0.24 |
| 2 | none | −0.019 | 0.13 |
| 3 | none | −0.041 | 0.30 |
| 4 | 4.5 | −0.009 | 0.38 |
| 5 | 2.9 | −0.186 | 0.38 |
| 6 | 3.9 | 0.177 | 0.34 |
| 7 | 3.5 | −0.249 | 0.34 |
| 8 | 5.0 | 0.183 | 0.39 |

Animals 1–3 have EBVs without any record of their own; their progeny inform them. Animal 4 has the second-highest record and an EBV near zero, because males average 4.36 and it is a male.

An EBV has three sources: parent average, the animal's own adjusted record, and progeny contributions.

## Accuracy

```math
\text{PEV}_i = C^{ii}\sigma^2_e,\qquad r_i = \sqrt{1-\frac{\text{PEV}_i}{(1+F_i)\sigma^2_A}}
```

## Useful properties

- $E(u\mid\hat u)=\hat u$: a unit of EBV is worth a unit of true breeding value, whatever the accuracy. So **rank on EBV**, not on accuracy.
- The animal model accounts for selection if the data that selection was based on are included.
- **Genetic groups** handle unknown parents from different years or origins. Without them BLUP assumes that all unknown parents come from one base. **Metafounders** extend this idea to single-step genomic models.

## Extensions

| Model | Adds | Use |
|---|---|---|
| Repeatability | permanent environment $pe$ | several records per animal |
| Maternal | $Z_m m$ and maternal $pe$ | weaning weight |
| Common environment | $c$ | litters |
| Random regression | coefficients on age | growth, lactation |

## Common mistakes

- Penalising an EBV again because its accuracy is low. The shrinkage has been done.
- Omitting culled animals' records, then being surprised by a biased trend.
- Comparing EBVs from groups with no genetic links.

## Lab

[`R/05_blup_animal_model.R`](../R/05_blup_animal_model.R): build $A^{-1}$, solve the equations, and confirm that GLS gives the same answer.

## Original material

- Notes: [Breeding value estimation](https://jvanderw.une.edu.au/Chapter10.pdf) · [Animal models](https://jvanderw.une.edu.au/Chapter11.pdf) · [Relationship matrix](https://jvanderw.une.edu.au/Chapter12.pdf) · [Selection](https://jvanderw.une.edu.au/Chapter13.pdf) · [Genetic groups](https://jvanderw.une.edu.au/Chapter14.pdf) · [Non-additive effects](https://jvanderw.une.edu.au/Chapter15.pdf)
- 2026, Blasco: [BLUP and REML](https://jvanderw.une.edu.au/BLUP%20and%20REML.pdf) · [Problems](https://jvanderw.une.edu.au/BLUP%20and%20REML%20Problems.pdf) · [Index v BLUP](https://jvanderw.une.edu.au/SelIndexvsBLUP.pdf)
- 2024: [Pedigree-based models](https://jvanderw.une.edu.au/Day3_2_Pedigree-based_model.pdf) · Spreadsheet: [stblup.xls](https://jvanderw.une.edu.au/stblup.xls)
