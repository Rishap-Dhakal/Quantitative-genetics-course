# 1. From genes to genetic variance

*Goal: explain why breeding values depend on allele frequency, and where additive variance comes from.*

## The core idea

A phenotype is a genotype effect plus an environment effect, $P = G + E$. Parents do not pass on genotypes. They pass on alleles, so we need a value attached to alleles. That is the **breeding value** $A$, and it leads to

```math
P = \mu + A + D + I + E, \qquad \sigma^2_P = \sigma^2_A + \sigma^2_D + \sigma^2_I + \sigma^2_E
```

with $D$ for dominance (interaction within a locus) and $I$ for epistasis (interaction between loci).

## One locus, all the way through

Give the genotypes A1A1, A1A2 and A2A2 the values $+a$, $d$ and $-a$, with frequencies $p^2$, $2pq$ and $q^2$ under Hardy–Weinberg.

| Quantity | Formula |
|---|---|
| Population mean | $M = a(p-q) + 2pqd$ |
| Average effect of substitution | $\alpha = a + d(q-p)$ |
| Breeding values (A1A1, A1A2, A2A2) | $2q\alpha,\ (q-p)\alpha,\ -2p\alpha$ |
| Additive variance | $\sigma^2_A = 2pq\alpha^2$ |
| Dominance variance | $\sigma^2_D = (2pqd)^2$ |

$\alpha$ is a **regression slope**: regress genotypic value on the number of A1 alleles, weighted by frequency. The fitted values are breeding values and the residuals are dominance deviations. This is exactly the model a GWAS fits, one SNP at a time.

<!--viz:locus-->
![Additive and dominance variance against allele frequency](../img/locus.png)

**Look for this:** with complete dominance ($d=a$) there is still plenty of *additive* variance, and it peaks when the favourable dominant allele is rare ($p=0.25$). Additive variance does not imply additive gene action.

## Worked example

$p=0.3,\ a=10,\ d=4$.

1. $\alpha = 10 + 4(0.7-0.3) = 11.6$
2. Mean $= 10(0.3-0.7) + 2(0.3)(0.7)(4) = -4 + 1.68 = -2.32$
3. $\sigma^2_A = 2(0.3)(0.7)(11.6^2) = 56.5$
4. $\sigma^2_D = (2 \times 0.3 \times 0.7 \times 4)^2 = 2.82$

Despite obvious dominance, 95% of the genetic variance at this locus is additive.

## Heritability and resemblance

- Narrow sense: $h^2 = \sigma^2_A/\sigma^2_P$ predicts response to selection. Broad sense: $H^2 = \sigma^2_G/\sigma^2_P$ matters for clones and inbred lines.
- Covariance between relatives is $a_{ij}\sigma^2_A + d_{ij}\sigma^2_D$. Half sibs share $\tfrac14\sigma^2_A$; full sibs share $\tfrac12\sigma^2_A + \tfrac14\sigma^2_D$ plus common environment.
- Heritability belongs to a trait **in a population in an environment**, not to a trait alone.

## Recombination and polyploids

Recombination does not change allele frequencies. It releases variance hidden in repulsion linkage. In autotetraploids there are five dosage classes and several dominance terms, and a parent passes on *pairs* of alleles, so some dominance is transmitted.

## Common mistakes

- Reading $\alpha$ as a biological constant. It changes whenever $p$ changes, unless $d=0$.
- Concluding "no epistasis" from a small $\sigma^2_I$. Interacting genes still generate mostly additive variance.
- Treating high heritability as "cannot be changed by management".

## Lab

[`R/01_single_locus.R`](../R/01_single_locus.R): build the table above from first principles, then find where $\sigma^2_A$ peaks.

## Original material

- 2024, day 2: [Additive](https://jvanderw.une.edu.au/Day2_2_Additive.pdf) · [Dominance](https://jvanderw.une.edu.au/Day2_3_Dominance.pdf) · [Epistasis](https://jvanderw.une.edu.au/Day2_4_Epistasis.pdf) · [Recombination](https://jvanderw.une.edu.au/Day2_5_Recombination.pdf) · [Polyploids](https://jvanderw.une.edu.au/Day2_6_Polyploids.pdf)
- 2014: [Building blocks](https://jvanderw.une.edu.au/2014Day1b%20Building%20Blocks.pdf) · Industry training: [Lecture 1](https://jvanderw.une.edu.au/SheepGenetics%20Lect%201.pdf)
- Spreadsheets: [singloc.xls](https://jvanderw.une.edu.au/singloc.xls)
