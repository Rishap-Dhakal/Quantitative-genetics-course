# 10. Genomic prediction

*Goal: explain where genomic accuracy comes from and predict it before spending money.*

## The core idea

Use *all* markers at once, significant or not. A **reference population** has genotypes and phenotypes. **Candidates** need genotypes only, so they can be selected young. Compared with pedigree, genomics sees the Mendelian sampling term: two full sibs have the same parent average and different GEBVs.

## Two views of one model

**SNP-BLUP** estimates marker effects, $y = Xb + Wa + e$. **GBLUP** predicts animals directly using

```math
G = \frac{WW'}{2\sum p_j(1-p_j)}, \qquad W_{ij} = m_{ij}-2p_j
```

They give **identical** GEBVs when $\sigma^2_a = \sigma^2_g/2\sum p_jq_j$. Choose by which is smaller, animals or SNPs. Replace the normal prior on effects and you have the Bayesian alphabet (module 8).

## Single step

Most animals are not genotyped. ssGBLUP blends pedigree and genomic relationships:

```math
H^{-1} = A^{-1} + \begin{bmatrix}0&0\\0&G^{-1}-A_{22}^{-1}\end{bmatrix}
```

$A_{22}$ is the pedigree relationship among genotyped animals. In practice blend $G$ with 5–10% of $A_{22}$, tune the two to the same base, and use **APY** to invert $G$ for very large numbers of genotyped animals. Metafounders handle missing pedigree.

## How accurate will it be?

```math
r = \sqrt{\frac{N h^2}{N h^2 + M_e}}, \qquad M_e \approx \frac{2N_eLN_{chr}}{\ln(4N_eL)}
```

$N$ is the reference size, $M_e$ the effective number of independent chromosome segments, and $L$ the length of a chromosome in Morgans. This assumes that the markers capture all the genetic variance. If they capture $q^2$ of it, accuracy is at most $q$.

<!--viz:gsacc-->
![Accuracy of genomic prediction against reference size](../img/gsacc.png)

**Look for this:** diverse populations (large $N_e$) need far larger references. A trait with $h^2=0.1$ needs five times the records of one with $h^2=0.5$ to reach the same accuracy.

## Worked example

$N=5000$, $h^2=0.5$, 30 chromosomes of 1 Morgan.

| $N_e$ | $M_e$ | Accuracy |
|---|---|---|
| 100 | 1001 | 0.84 |
| 500 | 3947 | 0.62 |
| 1000 | 7234 | 0.51 |

The 0.62 matches the 2016 course slides, which also report a **simulated accuracy of 0.82** for that case. The formula was well short there, so use it to compare designs rather than to promise a result. Real references also contain relatives, whose effective $N_e$ is much smaller.

## Validation

1. Hide the *youngest* animals' phenotypes, not random ones, because that is how it will be used.
2. **Predictive ability** is $r(\text{GEBV}, y)$. Divide by $h$ to approximate accuracy.
3. **Dispersion** is the slope of $y$ on GEBV. Below 1 means that the GEBVs are over-dispersed.
4. LR method: compare predictions for the same animals from partial and whole data.

In the lab, one validation set of 100 animals gives a true accuracy of 0.67, while $r(\text{GEBV},y)/h$ says 0.51. That gap is sampling error. Replicate the cross-validation.

## Sequence, imputation and decay

- **Imputation** fills in untyped SNPs from a denser reference. It works through family linkage (long haplotypes) and population LD (short ones). Rare alleles are the hard part, so judge it by correlation, not concordance.
- **Sequence data** contain the causal variants, but gains within a breed are usually small, because long LD already covers them. They help more across breeds or with preselected variants.
- Accuracy **decays** over generations as relationships and LD break down. Keep updating the reference.
- **Crossbreds:** train on crossbred performance if that is what you sell; purebred–crossbred $r_g$ is usually below 1.

## Common mistakes

- Selecting SNPs on the full data set and then cross-validating.
- Reporting across-breed accuracy that only reflects breed means.
- Assuming that an accuracy from close relatives applies to distant ones.

## Lab

[`R/10_genomic_prediction.R`](../R/10_genomic_prediction.R): prove that GBLUP equals SNP-BLUP, validate, and build an $H$ matrix.

## Original material

- 2016: [Accuracy of genomic prediction](https://jvanderw.une.edu.au/Day4aAccurcayofGP.pdf) · [Reference populations](https://jvanderw.une.edu.au/Day4dDesignofRefPop.pdf) · 2014: [GBV and GEBV](https://jvanderw.une.edu.au/2014Day4aGBV&GEBV.pdf), [Crossbreeding](https://jvanderw.une.edu.au/2014Day4c%20Crossbred.pdf), [Imputation](https://jvanderw.une.edu.au/2014Day5cImputation.pdf)
- 2015: [Genomic prediction](https://jvanderw.une.edu.au/gs_day4_genomicPrediction.pdf) · [With sequence](https://jvanderw.une.edu.au/gs_day5_genomicPredictionWithSequence.pdf) · [Practicals](https://jvanderw.une.edu.au/genomic_selection_course_practicals_Armidale_2015.pdf)
- 2023, Lourenco and Sargolzaei: [BLUPF90, ssGBLUP, metafounders](https://jvanderw.une.edu.au/aabc_materials2023.htm) · 2026: [Genomic selection](https://jvanderw.une.edu.au/Genomic%20Selection.pdf)
- Spreadsheet: [GSaccuracy.xlsm](https://jvanderw.une.edu.au/GSaccuracy.xlsm)
