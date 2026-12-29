# Quiz and flashcards

Generated from `quiz.txt`. Open an answer after you have committed to one.

## 1. From genes to genetic variance

**1. At a locus with a = 10 and d = 0, what does the average effect of substitution depend on?**

- A. Only a, because d is zero
- B. The allele frequency p
- C. Both a and p together
- D. The dominance variance

<details><summary>Answer</summary>

**A. Only a, because d is zero.** α = a + d(q − p). With d = 0 the frequency term vanishes.

</details>

**2. With complete dominance, at what frequency of the favourable dominant allele is additive variance highest?**

- A. p = 0.50
- B. p = 0.75
- C. p = 1.00
- D. p = 0.25

<details><summary>Answer</summary>

**D. p = 0.25.** The variance peaks when the dominant allele is rare, since most of the contrast is then between the common homozygote and the heterozygote.

</details>

**3. What do full sibs share beyond half the additive variance?**

- A. Half of the dominance variance
- B. None of the dominance variance
- C. A quarter of the dominance variance
- D. All of the dominance variance

<details><summary>Answer</summary>

**C. A quarter of the dominance variance.** Full sibs have probability 1/4 of sharing both alleles by descent. They often share common environment as well.

</details>

**4. A trait has h² = 0.8. Which statement is right?**

- A. The environment cannot change the average value
- B. Most phenotypic variance here is additive genetic
- C. Eighty percent of an animal's value is genetic
- D. The trait has the same h² in any other herd

<details><summary>Answer</summary>

**B. Most phenotypic variance here is additive genetic.** Heritability is a ratio of variances for one population in one environment. It says nothing about how far management could move the mean.

</details>

**5. Why are breeding values regression-based rather than equal to genotypic values?**

- A. Parents transmit alleles, not genotypes
- B. Genotypic values can't be measured
- C. Environment changes gene action
- D. Alleles always act additively

<details><summary>Answer</summary>

**A. Parents transmit alleles, not genotypes.** The breeding value is the part of genotypic value predicted by allele count. The rest is dominance deviation.

</details>

| Recall | Answer |
|---|---|
| Average effect of substitution | $\alpha = a + d(q-p)$ |
| Additive variance at one locus | $2pq\alpha^2$ |
| Dominance variance at one locus | $(2pqd)^2$ |
| Breeding value of A1A1 | $2q\alpha$ |

## 2. Linear models

**1. Two solutions of the same normal equations give different treatment effects. What is identical in both?**

- A. Every treatment effect
- B. Every estimable contrast
- C. The overall mean term
- D. The first solution value

<details><summary>Answer</summary>

**B. Every estimable contrast.** Estimable functions do not depend on which generalised inverse was used.

</details>

**2. When is GLS preferred over OLS?**

- A. When records are correlated or have unequal variance
- B. When the design matrix has too many columns to fit
- C. When there are only fixed effects to be estimated
- D. When the residuals are independent and homogeneous

<details><summary>Answer</summary>

**A. When records are correlated or have unequal variance.** GLS weights by the inverse of V. With V = Iσ² it reduces to OLS.

</details>

**3. A sire with 4 progeny averages +10. With σ²e/σ²s = 12, what is its random-effect estimate?**

- A. +3.3
- B. +7.5
- C. +10
- D. +2.5

<details><summary>Answer</summary>

**D. +2.5.** Shrinkage is 4 / (4 + 12) = 0.25, so 0.25 × 10 = 2.5.

</details>

**4. You want to compare two models with different fixed effects. What should you avoid?**

- A. A likelihood ratio using ML likelihoods
- B. An F or Wald test of the extra terms
- C. A likelihood ratio using REML likelihoods
- D. A check of residual plots for each one

<details><summary>Answer</summary>

**C. A likelihood ratio using REML likelihoods.** REML likelihoods are based on contrasts that change when the fixed effects change, so they are not comparable.

</details>

**5. What is the residual variance on the underlying scale for a binary trait with a logit link?**

- A. 1
- B. π²/3
- C. p(1 − p)
- D. Estimated from data

<details><summary>Answer</summary>

**B. π²/3.** It is fixed by the logistic distribution. The probit link uses 1.

</details>

| Recall | Answer |
|---|---|
| Condition for $k'b$ to be estimable | $k'(X'X)^-X'X = k'$ |
| GLS equations | $X'V^{-1}X\hat b = X'V^{-1}y$ |
| What BLUE stands for | Best linear unbiased estimator: smallest variance among linear unbiased estimators |
| Shrinkage factor for a random group mean | $n/(n+\sigma^2_e/\sigma^2_u)$ |

## 3. Response to selection

**1. You halve the generation interval and accuracy drops from 0.8 to 0.5, all else equal. What happens to annual gain?**

- A. It falls by 38%
- B. It stays the same
- C. It rises by 25%
- D. It rises by 60%

<details><summary>Answer</summary>

**C. It rises by 25%.** Gain is proportional to r / L: (0.5 / 0.5) relative to (0.8 / 1) = 1.25.

</details>

**2. What is the accuracy of selection on one own record when h² = 0.36?**

- A. 0.36
- B. 0.60
- C. 0.18
- D. 0.72

<details><summary>Answer</summary>

**B. 0.60.** r = h = √0.36.

</details>

**3. Selecting 10% gives i = 1.75. Roughly what does selecting 1% give?**

- A. 2.67
- B. 3.52
- C. 17.6
- D. 1.94

<details><summary>Answer</summary>

**A. 2.67.** Intensity rises slowly in the tail. Ten times the candidates give about 50% more intensity.

</details>

**4. Which trait gains most in accuracy from a progeny test, compared with an own record?**

- A. One with high heritability
- B. One with no additive variance
- C. One already measured repeatedly
- D. One with low heritability

<details><summary>Answer</summary>

**D. One with low heritability.** With h² = 0.1 an own record gives 0.32 and 50 progeny give 0.75.

</details>

**5. How should you split selection across age classes?**

- A. Equal numbers selected out of every age class
- B. Always select only from the youngest age class
- C. One truncation point on EBV across all ages
- D. Always select only the most accurate animals

<details><summary>Answer</summary>

**C. One truncation point on EBV across all ages.** A common threshold maximises the mean of those selected. The optimum age structure follows from it.

</details>

| Recall | Answer |
|---|---|
| Annual gain, two sexes | $\dfrac{i_mr_m+i_fr_f}{L_m+L_f}\,\sigma_A$ |
| Accuracy from $n$ half-sib progeny | $\sqrt{n/(n+\lambda)},\ \lambda=(4-h^2)/h^2$ |
| Intensity for selecting the best 5% | about 2.06 |
| Selection differential and response | $S=i\sigma_P$ and $R=h^2S$ |

## 4. Selection, variance and inbreeding

**1. What causes the Bulmer effect?**

- A. Permanent loss of alleles from small samples
- B. New mutations with unfavourable effects
- C. Inbreeding depression of the population mean
- D. Negative LD built up among selected parents

<details><summary>Answer</summary>

**D. Negative LD built up among selected parents.** It is a covariance effect between loci. Allele frequencies need not change at all.

</details>

**2. Selection stops. What happens to the variance lost to the Bulmer effect?**

- A. It remains lost until migration
- B. It falls further each generation
- C. Recombination restores most of it
- D. Mutation slowly replaces it

<details><summary>Answer</summary>

**C. Recombination restores most of it.** LD between unlinked loci halves each generation once selection stops.

</details>

**3. What is Ne with 5 males and 100 females under random mating?**

- A. About 105
- B. About 19
- C. About 53
- D. About 5

<details><summary>Answer</summary>

**B. About 19.** 4 × 5 × 100 / 105 = 19. The rarer sex dominates.

</details>

**4. Which part of the genetic variance is untouched by the Bulmer effect?**

- A. Mendelian sampling variance
- B. Between-family variance
- C. Variance among sires
- D. Variance of parent averages

<details><summary>Answer</summary>

**A. Mendelian sampling variance.** Segregation within families renews variance each generation. Only inbreeding of the parents reduces it.

</details>

**5. Why does BLUP selection tend to raise inbreeding compared with mass selection?**

- A. BLUP ignores pedigree when ranking the candidates
- B. BLUP reduces the accuracy of selecting among sibs
- C. BLUP selects more parents than mass selection does
- D. Relatives share information and get selected together

<details><summary>Answer</summary>

**D. Relatives share information and get selected together.** Family information raises the correlation among EBVs of sibs, more so at low heritability.

</details>

| Recall | Answer |
|---|---|
| Rate of inbreeding and $N_e$ | $\Delta F = 1/(2N_e)$ |
| $N_e$ from numbers of parents | $4N_mN_f/(N_m+N_f)$ |
| Variance reduction factor $k$ | $k=i(i-t)$ |
| Inbreeding coefficient from parents | Half the additive relationship between the parents |

## 5. Breeding values and BLUP

**1. What changes ordinary least squares equations into Henderson's mixed model equations?**

- A. Adding A⁻¹λ to the random-effect block
- B. Adding λ to the fixed-effect block
- C. Replacing the records by their ranks
- D. Deleting all animals without records

<details><summary>Answer</summary>

**A. Adding A⁻¹λ to the random-effect block.** That one term shrinks the solutions and links relatives.

</details>

**2. With both parents known and not inbred, what is added to the animal's own diagonal of A⁻¹?**

- A. 1
- B. 4/3
- C. 1/2
- D. 2

<details><summary>Answer</summary>

**D. 2.** The Mendelian sampling variance is 1/2, so its inverse is 2.

</details>

**3. Two bulls both have EBV +10, with accuracies 0.5 and 0.9. Which has the higher expected progeny mean?**

- A. The bull with accuracy 0.9
- B. The bull with accuracy 0.5
- C. They are expected to be equal
- D. It is impossible to compare

<details><summary>Answer</summary>

**C. They are expected to be equal.** E(u | û) = û. Accuracy tells you about risk, not about expectation.

</details>

**4. How can an animal without records have a non-zero EBV?**

- A. Its fixed effects are added to its EBV
- B. Relatives' records reach it through A⁻¹
- C. The program assigns it a random value
- D. It takes the average of all the records

<details><summary>Answer</summary>

**B. Relatives' records reach it through A⁻¹.** Relationships carry information both up and down the pedigree.

</details>

**5. What do genetic groups correct for?**

- A. Unknown parents from bases of different merit
- B. Different residual variance in each herd
- C. Non-additive gene action within the breed
- D. Repeated records on the same animals

<details><summary>Answer</summary>

**A. Unknown parents from bases of different merit.** Without groups all unknown parents are treated as one base population with mean zero.

</details>

| Recall | Answer |
|---|---|
| Variance ratio in the MME | $\lambda=(1-h^2)/h^2$ |
| Accuracy from PEV | $r=\sqrt{1-\text{PEV}/((1+F)\sigma^2_A)}$ |
| Diagonal of $A$ | $1+F_i$ |
| $1/d_i$ with 2, 1 or 0 known parents (no inbreeding) | 2, 4/3, 1 |

## 6. Estimating variance components

**1. In a paternal half-sib design, what does the between-sire variance estimate?**

- A. One half of the additive variance
- B. One quarter of the additive variance
- C. All of the additive variance
- D. One quarter of the phenotypic variance

<details><summary>Answer</summary>

**B. One quarter of the additive variance.** Half sibs have additive relationship 1/4.

</details>

**2. What is the main advantage of REML over ML?**

- A. It accounts for d.f. used by fixed effects
- B. It never needs any iterations to be solved
- C. It doesn't assume a normal distribution
- D. It gives larger likelihoods for any model

<details><summary>Answer</summary>

**A. It accounts for d.f. used by fixed effects.** ML variance estimates are biased downwards. The bias grows with the number of fixed effects.

</details>

**3. You test σ²s = 0 and get LRT = 3.0. The χ²(1) tail is 0.083. What p-value is appropriate?**

- A. 0.083
- B. 0.166
- C. 0.021
- D. 0.042

<details><summary>Answer</summary>

**D. 0.042.** Zero is on the boundary, so the reference is a 50:50 mixture and the tail is halved.

</details>

**4. Litter effects are left out of a pig model. What is the likely result?**

- A. Additive variance is underestimated
- B. Residual variance becomes negative
- C. Additive variance is overestimated
- D. Heritability is estimated as zero

<details><summary>Answer</summary>

**C. Additive variance is overestimated.** Full sibs look alike partly through shared litter environment, and the model gives the credit to genes.

</details>

**5. What does an AR1 ⊗ AR1 residual structure describe in a field trial?**

- A. A different residual variance for every plot in the trial
- B. Correlation that fades with row and column distance
- C. Genetic correlation among the varieties being tested
- D. Random block effects with no spatial pattern within

<details><summary>Answer</summary>

**B. Correlation that fades with row and column distance.** Neighbouring plots are more alike. Correlation falls by a constant factor per row and per column.

</details>

| Recall | Answer |
|---|---|
| Half-sib heritability | $4\sigma^2_s/(\sigma^2_s+\sigma^2_e)$ |
| Best half-sib family size for estimating $h^2$ | About $4/h^2$ |
| Drop in log-likelihood that marks a 95% interval | 1.92 units |
| Parameters in an unstructured $t\times t$ matrix | $t(t+1)/2$ |

## 7. Multi-trait selection and breeding objectives

**1. What are the optimal selection index weights?**

- A. b = G⁻¹Pv
- B. b = PG⁻¹v
- C. b = P⁻¹Gv
- D. b = Gv

<details><summary>Answer</summary>

**C. b = P⁻¹Gv.** They maximise the correlation between index and objective.

</details>

**2. You have multi-trait BLUP EBVs for every trait in the objective. How should you combine them?**

- A. Weight each EBV by its heritability
- B. Weight each EBV by its economic value
- C. Weight each EBV by its own accuracy
- D. Recompute P⁻¹G and apply it to them

<details><summary>Answer</summary>

**B. Weight each EBV by its economic value.** Multi-trait EBVs already contain the correct regressions.

</details>

**3. When does indirect selection on X beat direct selection on Y (same intensity)?**

- A. When rg × hX is greater than hY
- B. When rg is greater than zero
- C. When hX is greater than hY
- D. When rp is greater than rg

<details><summary>Answer</summary>

**A. When rg × hX is greater than hY.** CR / R = rg hX / hY.

</details>

**4. An economic value should be calculated while other objective traits are**

- A. changing with it
- B. left unspecified
- C. set to zero gain
- D. held constant

<details><summary>Answer</summary>

**D. held constant.** Otherwise you double count benefits or costs already carried by the other traits.

</details>

**5. You force zero change in a trait. What happens to total economic response, compared with the optimal index?**

- A. It always doubles
- B. It is always equal
- C. It can't be higher
- D. It is always zero

<details><summary>Answer</summary>

**C. It can't be higher.** A constraint can never improve the optimum. The implied cost shows what the restriction is worth.

</details>

| Recall | Answer |
|---|---|
| Response in the objective | $R_H=i\sigma_I$ |
| Response in each trait | $i\,b'G/\sigma_I$ |
| Correlated response | $i\,h_Xh_Yr_g\sigma_{P_Y}$ |
| Desired-gains weights | $b=G^{-1}d$ |

## 8. Bayesian methods

**1. The prior is Beta(1, 1) and 3 of 10 animals are affected. What is the posterior?**

- A. Beta(3, 7)
- B. Beta(3, 10)
- C. Beta(4, 11)
- D. Beta(4, 8)

<details><summary>Answer</summary>

**D. Beta(4, 8).** Add successes to the first parameter and failures to the second.

</details>

**2. In what sense is BLUP Bayesian?**

- A. It always samples breeding values by Gibbs sampling
- B. It uses a flat prior distribution on breeding values
- C. It is the posterior mean of u with known variances
- D. It estimates the variance components from a prior

<details><summary>Answer</summary>

**C. It is the posterior mean of u with known variances.** The normal distribution of u with variance Aσ²A acts as the prior.

</details>

**3. What does a 95% credible interval say?**

- A. 95% of repeated experiments give this exact interval
- B. P(parameter in interval) = 0.95, given data and model
- C. 95% of the observed records fall inside the interval
- D. The hypothesis of no effect is rejected in 95% of cases

<details><summary>Answer</summary>

**B. P(parameter in interval) = 0.95, given data and model.** The second idea belongs to confidence intervals and refers to the procedure.

</details>

**4. A chain keeps 10,000 samples with an effective size of 150. What should you do?**

- A. Run it longer or improve the sampler's mixing
- B. Report it, since 10,000 samples is plenty
- C. Thin to 150 samples, then report normally
- D. Remove the prior and then run it once more

<details><summary>Answer</summary>

**A. Run it longer or improve the sampler's mixing.** Precision depends on effective size. Thinning throws information away rather than adding any.

</details>

**5. Which prior sets a share of SNP effects exactly to zero?**

- A. BayesA
- B. SNP-BLUP
- C. Bayesian LASSO
- D. BayesCπ

<details><summary>Answer</summary>

**D. BayesCπ.** BayesA and the LASSO shrink strongly but do not put probability mass on zero.

</details>

| Recall | Answer |
|---|---|
| Posterior in one line | Posterior is proportional to likelihood × prior |
| Beta–binomial update | Beta$(a+k,\ b+n-k)$ |
| Gibbs sampling | Draw each parameter in turn from its conditional distribution given all the others |
| Prior in BayesB | Many effects exactly zero, the rest $t$-distributed |

## 9. Linkage disequilibrium, QTL mapping and GWAS

**1. A marker has r² = 0.25 with a QTL. How much larger must the sample be, compared with testing the QTL itself?**

- A. About 4 times
- B. About 2 times
- C. About 16 times
- D. No larger at all

<details><summary>Answer</summary>

**A. About 4 times.** Required sample size scales with 1 / r².

</details>

**2. Ne = 100. What is the expected r² at 1 cM?**

- A. 0.71
- B. 0.05
- C. 0.50
- D. 0.20

<details><summary>Answer</summary>

**D. 0.20.** 1 / (1 + 4 × 100 × 0.01) = 1/5.

</details>

**3. A GWAS has λ = 3 without a relationship matrix and 1.02 with one. What is the best reading?**

- A. The trait is controlled by few genes
- B. The model with G has lost all power
- C. Structure caused most of the inflation
- D. Genotyping error caused the inflation

<details><summary>Answer</summary>

**C. Structure caused most of the inflation.** Relatedness made many SNPs track family or breed. The mixed model absorbed it.

</details>

**4. Why can GWAS map more finely than a half-sib QTL study?**

- A. It uses more accurate phenotypes on each animal
- B. It uses many generations of past recombination
- C. It doesn't need any correction for relatedness
- D. It tests a smaller number of markers in total

<details><summary>Answer</summary>

**B. It uses many generations of past recombination.** Historical recombination breaks LD down to short distances.

</details>

**5. A significant SNP effect shrinks by half in replication. What is the usual cause?**

- A. Winner's curse in the discovery sample
- B. Epistasis that is absent in discovery
- C. LD that increased between the studies
- D. Bonferroni correction being too strict

<details><summary>Answer</summary>

**A. Winner's curse in the discovery sample.** Estimates that pass a strict threshold are selected for being large.

</details>

| Recall | Answer |
|---|---|
| $r^2$ between two loci | $D^2/(p_Aq_Ap_Bq_B)$ |
| Expected LD at distance $c$ | $1/(1+4N_ec)$ |
| Age of LD at distance $c$ Morgans | About $1/(2c)$ generations |
| Bonferroni v FDR | Any false positive v the share of false positives among the hits |

## 10. Genomic prediction

**1. GBLUP and SNP-BLUP give the same GEBVs. How should you choose between them?**

- A. By whether the trait has major genes
- B. By whether animals or SNPs are fewer
- C. By which one has the higher accuracy
- D. By whether the pedigree is complete

<details><summary>Answer</summary>

**B. By whether animals or SNPs are fewer.** They are equivalent models, so only computing differs.

</details>

**2. What does ssGBLUP add to A⁻¹ for the genotyped animals?**

- A. G⁻¹ − A₂₂⁻¹
- B. G − A₂₂
- C. G⁻¹ + A₂₂⁻¹
- D. (G − A₂₂)⁻¹

<details><summary>Answer</summary>

**A. G⁻¹ − A₂₂⁻¹.** The pedigree information among genotyped animals is replaced by genomic information.

</details>

**3. N = 2000, h² = 0.5, Me = 1000. What accuracy does the Daetwyler formula give?**

- A. 0.50
- B. 0.82
- C. 0.58
- D. 0.71

<details><summary>Answer</summary>

**D. 0.71.** Nh² = 1000, so √(1000 / 2000) = 0.71.

</details>

**4. The regression of y on GEBV in validation animals is 0.7. What does it mean?**

- A. GEBVs are under-dispersed
- B. Accuracy must equal 0.7
- C. GEBVs are over-dispersed
- D. Heritability is about 0.7

<details><summary>Answer</summary>

**C. GEBVs are over-dispersed.** A slope below 1 means that differences among GEBVs overstate the real differences.

</details>

**5. What does genomic prediction capture that a pedigree parent average can't?**

- A. Average merit of the two parents of each animal
- B. Mendelian sampling differences among full sibs
- C. Effects of the herd in which each animal lives
- D. Dominance deviations between the two parents

<details><summary>Answer</summary>

**B. Mendelian sampling differences among full sibs.** Full sibs have equal parent averages but inherit different segments.

</details>

| Recall | Answer |
|---|---|
| VanRaden's first $G$ | $WW'/2\sum p_j(1-p_j)$ |
| Daetwyler accuracy | $\sqrt{Nh^2/(Nh^2+M_e)}$ |
| Predictive ability to accuracy | Divide $r(\text{GEBV},y)$ by $h$ |
| What raises $M_e$ | Larger $N_e$ and a longer genome |

## 11. Genotype by environment interaction

**1. Which result shows that GxE will change selection decisions?**

- A. A larger genetic variance in one environment
- B. A highly significant environment main effect
- C. A low genetic correlation between environments
- D. A larger residual variance in one environment

<details><summary>Answer</summary>

**C. A low genetic correlation between environments.** A low rg implies re-ranking. Unequal variance alone is scaling.

</details>

**2. In Finlay–Wilkinson, a slope of 1 means that the genotype**

- A. doesn't respond to the environment
- B. responds like the average genotype
- C. has the highest mean performance
- D. has the lowest residual variance

<details><summary>Answer</summary>

**B. responds like the average genotype.** Slopes are relative to the average response, so the mean slope is 1.

</details>

**3. rg between nucleus and farm is 0.7, with equal accuracies. How much of the direct gain reaches the farm?**

- A. 70%
- B. 49%
- C. 30%
- D. 84%

<details><summary>Answer</summary>

**A. 70%.** The correlated response is proportional to rg.

</details>

**4. Why use a factor analytic model with 20 environments?**

- A. It assumes that all the correlations are equal
- B. It removes the need for any genetic connections
- C. It forces genetic variance to be equal everywhere
- D. It needs far fewer parameters than unstructured

<details><summary>Answer</summary>

**D. It needs far fewer parameters than unstructured.** FA(1) uses 40 parameters, against 210 for an unstructured matrix.

</details>

**5. You want to predict untested genotypes in untested environments. Which validation is right?**

- A. Leave out random plots from anywhere at all
- B. Leave out genotypes in the tested environments
- C. Leave out genotypes and environments together
- D. Leave out environments with tested genotypes

<details><summary>Answer</summary>

**C. Leave out genotypes and environments together.** The validation must copy the prediction problem, otherwise accuracy is overstated.

</details>

| Recall | Answer |
|---|---|
| Finlay–Wilkinson interaction term | $\beta_iE_j$ with $E_j$ the environment mean |
| AMMI | Additive main effects, then an SVD of the interaction residuals |
| Factor analytic covariance | $\Lambda\Lambda'+\Psi$ |
| Efficiency of indirect selection | $r_g\,r_1/r_2$ |

## 12. Designing breeding programs

**1. What does optimal contribution selection maximise?**

- A. Accuracy for a fixed testing cost
- B. The number of parents in each year
- C. Intensity for a fixed family size
- D. Merit with a penalty on coancestry

<details><summary>Answer</summary>

**D. Merit with a penalty on coancestry.** It maximises c'û − λc'Ac, where the second term is parental coancestry.

</details>

**2. In the lab's ten-generation simulation, why did 2 sires gain less than 5 sires?**

- A. Selection intensity was lower at first
- B. The generation interval was longer
- C. Variance was lost quickly to inbreeding
- D. Accuracy of dams was much lower

<details><summary>Answer</summary>

**C. Variance was lost quickly to inbreeding.** High early intensity was paid for by lost variance.

</details>

**3. Genomic selection cuts ΔF per generation but halves the interval. What should you monitor?**

- A. ΔF per family
- B. ΔF per year
- C. F of dams only
- D. Pedigree depth

<details><summary>Answer</summary>

**B. ΔF per year.** Faster turnover can raise annual inbreeding even if each cycle is better.

</details>

**4. What does two-stage selection usually offer?**

- A. Most of the gain at a much lower testing cost
- B. More gain than testing every candidate fully
- C. A lower selection intensity but no savings
- D. Higher heritability in the second-stage trait

<details><summary>Answer</summary>

**A. Most of the gain at a much lower testing cost.** A cheap first screen focuses costly measurement on the best candidates.

</details>

**5. Which trait benefits most from genomic selection?**

- A. Growth rate, measured early on both sexes
- B. Coat colour, controlled by one known gene
- C. Body weight, with h² = 0.6 at weaning
- D. Carcass quality, measured after slaughter

<details><summary>Answer</summary>

**D. Carcass quality, measured after slaughter.** Candidates can't have own records, so genomic information adds the most.

</details>

| Recall | Answer |
|---|---|
| Optimal contribution objective | $\max c'\hat u-\lambda c'Ac$ |
| Long-term yearly contribution of a new cohort | $1/(L_m+L_f)$ |
| Differential evolution trial vector | $x_a+F(x_b-x_c)$ |
| What mate allocation does to long-term $\Delta F$ | It delays inbreeding but does not change the long-term rate |

## 13. Wider topics

**1. Groups of 5 with direct effect +2 and social effect −1 for an animal. What is its total breeding value?**

- A. −2
- B. +1
- C. −3
- D. +2

<details><summary>Answer</summary>

**A. −2.** TBV = A_D + (n − 1)A_S = 2 + 4 × (−1) = −2. It performs well and costs its group more.

</details>

**2. R₀ falls from 2 to 0.9 through selection. What happens after one infected animal arrives?**

- A. About 90% of animals still catch it
- B. The epidemic peaks a little earlier
- C. Every animal has become resistant
- D. Large outbreaks no longer occur

<details><summary>Answer</summary>

**D. Large outbreaks no longer occur.** Below 1 each case causes fewer than one new case on average, so chains die out.

</details>

**3. X → Z ← Y with X and Y independent. What happens if you adjust for Z?**

- A. X and Y stay independent
- B. Confounding is removed
- C. X and Y become associated
- D. The effect of X is halved

<details><summary>Answer</summary>

**C. X and Y become associated.** Z is a collider. Conditioning on it opens a path.

</details>

**4. What is the main point of the false discovery rate?**

- A. Limits the chance of making even a single false hit
- B. Limits the expected share of false hits among all hits
- C. Limits the share of true effects that are missed
- D. Limits the number of tests that can be performed

<details><summary>Answer</summary>

**B. Limits the expected share of false hits among all hits.** Controlling the chance of any false hit is family-wise control (Bonferroni).

</details>

**5. A base call has Phred quality Q30. What is its error probability?**

- A. 1 in 1000
- B. 1 in 30
- C. 1 in 300
- D. 3 in 100

<details><summary>Answer</summary>

**A. 1 in 1000.** P = 10^(−30/10) = 0.001.

</details>

| Recall | Answer |
|---|---|
| Total breeding value with social effects | $A_D+(n-1)A_S$ |
| $R_0$ in an SIR model | $\beta/\gamma$ |
| Collider rule | Do not condition on it: that creates a false association |
| McDonald–Kreitman share of adaptive substitutions | $1-\dfrac{D_sP_n}{D_nP_s}$ |
