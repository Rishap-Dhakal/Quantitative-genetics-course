# 9. Linkage disequilibrium, QTL mapping and GWAS

*Goal: judge whether an association is real, and how far a marker can see.*

## Linkage and LD

**Linkage** is physical: two loci on one chromosome recombine rarely. **Linkage disequilibrium** is statistical: alleles at two loci occur together more often than chance. LD can also come from selection, drift, admixture or family structure.

```math
D = p_{AB}-p_Ap_B, \qquad r^2 = \frac{D^2}{p_Aq_Ap_Bq_B}, \qquad E(r^2)\approx\frac{1}{1+4N_ec}
```

$r^2$ is the share of QTL variance that a marker captures, so sample size must rise by $1/r^2$ to keep the same power. $D'$ rescales $D$ by its maximum and tends to be inflated with rare alleles or small samples.

<!--viz:ld-->
![Expected decay of LD with distance for different effective sizes](../img/ld.png)

**Look for this:** with $N_e=100$, expected $r^2$ is 0.71 at 0.1 cM, 0.20 at 1 cM and 0.05 at 5 cM. Smaller populations keep LD further, so they need fewer markers and give *poorer* mapping resolution. LD at distance $c$ Morgans reflects $N_e$ about $1/(2c)$ generations ago.

## From QTL mapping to GWAS

| | Linkage mapping | GWAS / LD mapping |
|---|---|---|
| Uses | recombination within the pedigree | historical recombination |
| Material | half-sib families, F2, RILs, NAM | population samples |
| Resolution | 10–30 cM | far finer |
| Main risk | low power, wide intervals | population structure |

The granddaughter design, interval mapping and MAGIC populations belong to the first column. IBD methods estimate the probability that haplotypes descend from one ancestor and connect the two.

## The GWAS model

```math
y = Xb + z_j a_j + g + e, \qquad g\sim N(0, G\sigma^2_g)
```

$g$ (and principal components, if needed) absorbs relatedness. Without it any SNP that tracks family or breed looks significant.

<!--viz:gwas-->
![Simulated Manhattan plot with and without structure correction](../img/gwas.png)

**Look for this:** switch the correction off. Two sub-populations differ for an environmental reason, and dozens of SNPs light up. The true QTL is the only one left once structure is modelled.

## Worked example

Haplotype frequencies AB 0.5, Ab 0.1, aB 0.1, ab 0.3, so $p_A=p_B=0.6$.

$D = 0.5-0.36 = 0.14$, $r^2 = 0.14^2/0.24^2 = 0.34$, $D' = 0.14/0.24 = 0.58$.

A marker in this LD captures 34% of the QTL variance and needs about three times the sample.

In the lab, a strongly structured sample gives an inflation factor $\lambda=11.4$ and 190 false hits. Two principal components bring that to $\lambda=0.97$ and none, and the QTL is still found.

## Thresholds

- **Bonferroni** $0.05/m$: strict, controls any false positive, and is conservative when SNPs are correlated.
- **FDR** (Benjamini–Hochberg): accepts a stated share of false positives among the hits.
- $\lambda_{GC}$ well above 1 suggests structure. Polygenic traits in big samples also raise it, so check LD score regression too.

## SNP heritability

GREML estimates the variance captured by all SNPs together. The usual $G$ assumes that every standardised SNP contributes equally; **LDAK** weights SNPs by local LD and allele frequency. The gap between pedigree and SNP heritability reflects imperfect LD and rare variants. For a disease with prevalence $K$ in a random sample, convert to the liability scale with $h^2_l = h^2_o K(1-K)/z^2$, where $z$ is the normal density at the threshold.

## Common mistakes

- Reporting effect sizes from the discovery sample. The **winner's curse** inflates them; replicate.
- Fitting the tested SNP inside $G$ as well, which costs power. Leave out its chromosome.
- Calling the top SNP the causal gene.

## Lab

[`R/09_ld_gwas.R`](../R/09_ld_gwas.R): compute LD, then run a GWAS with and without principal components.

## Original material

- 2015, Hayes and Daetwyler: [Course notes](https://jvanderw.une.edu.au/GenomicPredictionCourseNotesArmidale2015.pdf) · [GWAS](https://jvanderw.une.edu.au/gs_day3_gwas.pdf) · 2023: [GWAS and single-step labs](https://jvanderw.une.edu.au/aabc_materials2023.htm)
- 2003: [QTL mapping](https://jvanderw.une.edu.au/aabc_materialsp3.htm) · 2008: [LD and genomic selection](https://jvanderw.une.edu.au/aabc_materials2008.htm) · 2011: [Experimental populations](https://jvanderw.une.edu.au/Wednesday.pdf), [LD mapping](https://jvanderw.une.edu.au/Thursday.pdf), [IBD inference](https://jvanderw.une.edu.au/all_2pp_for_web.pdf) · 2016: [Complex traits](https://jvanderw.une.edu.au/aabc_materials2016.htm)
