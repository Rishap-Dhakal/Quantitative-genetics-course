# 13. Wider topics

*Goal: a working grasp of the specialist courses, enough to know when you need them.*

## Social genetic effects (2009)

An animal's phenotype depends on its own genes and on its group mates' genes:

```math
P_i = A_{D,i} + \sum_{j\ne i}A_{S,j} + E, \qquad TBV_i = A_{D,i} + (n-1)A_{S,i}
```

```math
\sigma^2_{TBV} = \sigma^2_{A_D} + 2(n-1)\sigma_{A_{DS}} + (n-1)^2\sigma^2_{A_S}
```

With eight per group, a tiny social variance (5% of the direct variance) gives a total heritable variance of 3.45 when the correlation is zero, more than three times the direct variance alone. With a correlation of −0.6 (competition) it is 1.57. Selecting individuals on their own performance can then make the *group* worse. Selecting on group or kin performance fixes this. **Maternal effects** are the same idea with the dam as the only social partner.

## Infection dynamics (2018)

```math
\frac{dS}{dt}=-\beta\frac{SI}{N},\quad \frac{dI}{dt}=\beta\frac{SI}{N}-\gamma I,\quad R_0=\frac{\beta}{\gamma}
```

<!--viz:sir-->
![SIR epidemic curves](../img/sir.png)

**Look for this:** lowering $R_0$ from 3 to 1.5 cuts the share ever infected from 94% to 58%. Below 1 the outbreak dies out. Breeding does not need every animal to be resistant, only enough to bring $R_0$ under 1.

Three host traits matter: **susceptibility**, **infectivity** and **recoverability** (and tolerance, meaning performance at a given burden). Binary "sick or not" records capture mostly susceptibility and carry little information, so record times of infection if you can. Stochastic models are needed for small groups, where chance can end an outbreak early.

## Causal graphs (2019)

| Pattern | Name | Condition on Z? |
|---|---|---|
| X → Z → Y | chain (mediator) | blocks the path; do not, if you want the total effect |
| X ← Z → Y | fork (confounder) | yes, it removes the bias |
| X → Z ← Y | collider | **no**, it creates a false association |

**Structural equation models** put numbers on the arrows, and an indirect effect is the product of its path coefficients. Path analysis was Sewall Wright's invention, and a pedigree is a causal graph. **Instrumental variables** use something that affects X but touches Y only through X; with genotypes as instruments this is Mendelian randomisation. A selected data set is a collider: selected animals can show a correlation that the population lacks.

## Gene expression (2006)

Thousands of tests on few samples. Normalise first, model gene-specific variance with shrinkage, and control the **false discovery rate**. In the lab, with 100 real effects among 1000 tests, Bonferroni finds 33 with no false hits. Benjamini–Hochberg at 5% finds 81, of which 4 are false.

## Ancestral recombination graphs (2024)

An ARG records the full genealogy of a sample: one tree per genome segment, changing at recombinations. Pedigree $A$ is the *expected* sharing, $G$ is the *observed* sharing at markers, and an ARG gives sharing along actual branches. Tree sequences store this compactly, and linear models can place effects on branches.

## Bioinformatics and sequence (2004, 2015)

Alignment scores matches against mismatches and gaps, using matrices such as PAM or BLOSUM for proteins. For variant calls, quality is on the Phred scale, $Q=-10\log_{10}P(\text{error})$, so Q30 is one error in a thousand. Low coverage misses heterozygotes, which is why imputation usually follows.

## Scientific writing (2003, 2005)

Write the hypothesis first. Let the Introduction lead to it, the Results test it, and the Discussion answer it. If a paragraph serves none of these, cut it.

## Common mistakes

- Adjusting for every available variable. Colliders and mediators do harm.
- Selecting for individual growth in group-housed animals without checking the social effects.
- Averaging away an epidemic's timing.

## Lab

[`R/13_wider_topics.R`](../R/13_wider_topics.R): one short block for each topic.

## Original material

- 2009, Bijma: [Introduction](https://jvanderw.une.edu.au/lecture1_introduction.pdf) · [Estimation](https://jvanderw.une.edu.au/lecture2_variance_component_estimation.pdf) · [Response](https://jvanderw.une.edu.au/lecture3_response_to_selection.pdf) · [Maternal effects](https://jvanderw.une.edu.au/lecture4_maternal_effects.pdf)
- [2018 infection dynamics](https://jvanderw.une.edu.au/aabc_materials2018.htm) · [2019 graphical models](https://jvanderw.une.edu.au/aabc_materials2019.htm) · [2006 gene expression](https://jvanderw.une.edu.au/aabc_materials2006.htm) · [2004 bioinformatics](https://jvanderw.une.edu.au/aabc_materials2004.htm) · 2003: [Scientific writing](https://jvanderw.une.edu.au/Lindsay.pdf)
- 2024: [Ancestral recombination graphs](https://jvanderw.une.edu.au/Day5_2_Ancestral_recombination_graphs.pdf) · [Linear models for trees](https://jvanderw.une.edu.au/Day5_3_Linear_model_for_trees.pdf)
