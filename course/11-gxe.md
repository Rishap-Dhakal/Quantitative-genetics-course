# 11. Genotype by environment interaction

*Goal: recognise GxE that matters, choose a model for it, and decide where to test.*

## Two kinds

- **Scaling:** differences between genotypes grow or shrink, ranks hold. Adjust and move on.
- **Re-ranking:** the best genotype changes. This is the kind that alters breeding decisions.

Falconer's insight: treat performance in two environments as **two traits**. The genetic correlation $r_g$ between them measures re-ranking.

<!--viz:gxe-->
![Reaction norms of ten genotypes across an environmental gradient](../img/gxe.png)

**Look for this:** increase the slope variance and lines start to cross. The correlation between the two extreme environments falls even though each genotype's average has not changed.

## Choosing a model

| Model | Equation for the interaction | Good for |
|---|---|---|
| Finlay–Wilkinson | $\beta_i E_j$, with $E_j$ the environment mean | quick stability summary |
| AMMI | $\sum_k \lambda_k u_{ik}v_{jk}$ (an SVD of the residuals) | patterns, biplots |
| Factorial regression | $\sum_k \beta_{ik} x_{jk}$ with measured covariates | explaining and predicting |
| Factor analytic (FA) | $G = \Lambda\Lambda'+\Psi$ | many trials, unbalanced data |
| Reaction norm / random regression | $u_i(x) = \phi(x)'a_i$ | continuous environment or age |
| QTL × E | marker effect per environment | mechanism, marker selection |

Random regression gives a covariance function: $\mathrm{Cov}[u(x_1),u(x_2)] = \phi(x_1)'K\phi(x_2)$. Longitudinal data (growth, lactation) use the same machinery with time in place of environment.

## What GxE costs

If you select in environment 1 and farm in environment 2, efficiency relative to direct selection is

```math
\frac{CR_2}{R_2} = r_g\,\frac{r_1}{r_2} \quad\text{(accuracies } r_1, r_2 \text{, equal intensity)}
```

With $r_g=0.6$ and equal accuracies you lose 40% of the gain. In animal breeding, $r_g$ below roughly 0.6 is often quoted as the point where separate breeding programs become worthwhile. Above it, one program that tests in both environments usually does better.

## Worked example

The lab simulates 20 genotypes in 8 environments with differing slopes. Neighbouring environments correlate at 0.86 and the two extremes at −0.14. The first AMMI axis holds 85% of the interaction, since the data were built with a single gradient. Real trials seldom reduce to one axis so neatly.

An FA(1) model with loadings 0.9, 0.8, 0.5, 0.2 describes a 4 × 4 covariance matrix with 8 numbers in place of 10. With 20 environments the saving is 40 against 210.

## Uniformity: environment inside a genotype

Some genotypes have more variable offspring. In this view the *residual variance* is itself a trait, commonly $\sigma^2_{e,i} = \exp(\mu_v + a_{v,i})$. Its heritability is low (often a few percent) but the **genetic coefficient of variation** can be large, so selection works with many records per family. Double hierarchical GLMs fit mean and variance together.

## Genomics

Markers replicate *alleles* across environments even when genotypes are not replicated. Combine $G$ with an environment kernel $\Omega$ from environmental covariates: $\mathrm{Var}(gE) = \sigma^2\,(ZGZ') \circ \Omega$. The cross-validation scheme must match the question: new genotypes, new environments, or both.

## Common mistakes

- Using the environment mean as a covariate when few genotypes define it.
- Calling a significant GxE term important without checking whether ranks change.
- Reporting accuracy for tested environments as though it held for new ones.

## Lab

[`R/11_gxe.R`](../R/11_gxe.R): Finlay–Wilkinson, AMMI, FA and random regression in one script.

## Original material

- 2017, Bijma and Mulder: [Basic concepts](https://jvanderw.une.edu.au/Mo_1%20Basic%20Concepts.pdf) · [Response with GxE](https://jvanderw.une.edu.au/Mo_2%20response%20to%20selection.pdf) · [Estimation](https://jvanderw.une.edu.au/Tu1_Estimation%20of%20GxE.pdf) · [Genomics](https://jvanderw.une.edu.au/Tu2_Genomics%20and%20GxE.pdf) · [Uniformity](https://jvanderw.une.edu.au/We_1%20Uniformity.pdf)
- 2017, plant models: [Introduction](https://jvanderw.une.edu.au/Th_2a%20Modelling%20GxE%20in%20plant%20breeding%20-%20%20Introduction.pdf) · [AMMI](https://jvanderw.une.edu.au/Th_2c%20AMMI%20and%20factorial%20regression%20MM&PB.pdf) · [Variances](https://jvanderw.une.edu.au/Fr_1a%20Modelling%20the%20variance%20in%20GxE%20data_MM&PB.pdf) · [QTL × E](https://jvanderw.une.edu.au/Fr_1b%20QTLxE%20models%20to%20model%20GxE_MM_PB.pdf)
- 2024: [Multi-environment trials](https://jvanderw.une.edu.au/Day4_04_Lect_GxEinteraction.pdf) · [Simulating GxE](https://jvanderw.une.edu.au/Day4_05_Lect_GxEsimulation.pdf) · Notes: [Random regression](https://jvanderw.une.edu.au/Chapter19.pdf)
