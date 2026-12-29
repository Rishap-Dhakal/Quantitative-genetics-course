# Module 1 - Single-locus model: means, breeding values, VA and VD
# Genotypic values: A1A1 = +a, A1A2 = d, A2A2 = -a ; p = freq(A1)
single_locus <- function(p, a, d) {
  q <- 1 - p
  alpha <- a + d * (q - p)                       # average effect of substitution
  freq  <- c(p^2, 2*p*q, q^2)
  G     <- c(a, d, -a)
  mean  <- sum(freq * G)
  BV    <- c(2*q, q - p, -2*p) * alpha           # breeding values
  DD    <- G - mean - BV                         # dominance deviations
  list(mean = mean, alpha = alpha,
       table = data.frame(geno = c("A1A1","A1A2","A2A2"), freq, G, BV, DD),
       VA = sum(freq * BV^2), VD = sum(freq * DD^2))
}
r <- single_locus(p = 0.3, a = 10, d = 4)
print(r$table, digits = 4)
cat(sprintf("mean %.3f  alpha %.3f  VA %.3f  VD %.3f\n", r$mean, r$alpha, r$VA, r$VD))
# Check against the closed forms VA = 2pq alpha^2, VD = (2pqd)^2
p <- 0.3; q <- 0.7
stopifnot(all.equal(r$VA, 2*p*q*r$alpha^2), all.equal(r$VD, (2*p*q*4)^2))
# TRY: set d = a (complete dominance) and find the p that maximises VA
f <- function(p) single_locus(p, 10, 10)$VA
cat("Complete dominance: VA peaks at p =", round(optimize(f, c(0,1), maximum = TRUE)$maximum, 3), "\n")
