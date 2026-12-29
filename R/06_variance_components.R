# Module 6 - Variance components in a half-sib design: ANOVA, EM-REML, LRT
set.seed(42); s <- 60; n <- 12; VA <- 0.4; VP <- 1           # h2 = 0.40, sire variance = VA/4
sire <- gl(s, n); y <- 10 + rnorm(s, 0, sqrt(VA/4))[sire] + rnorm(s*n, 0, sqrt(VP - VA/4))
m <- tapply(y, sire, mean); MSB <- n*var(m); MSW <- sum((y - m[sire])^2)/(s*(n-1))
cat(sprintf("ANOVA : Vs %.4f  Ve %.4f  h2 %.3f\n", (MSB-MSW)/n, MSW, 4*((MSB-MSW)/n)/((MSB-MSW)/n+MSW)))
X <- matrix(1, s*n, 1); Z <- model.matrix(~ sire - 1); Vs <- .5; Ve <- .5
for (it in 1:2000) {                                         # EM-REML
  C  <- rbind(cbind(crossprod(X), t(X)%*%Z), cbind(t(Z)%*%X, crossprod(Z) + diag(s)*Ve/Vs))
  Ci <- solve(C); sol <- Ci %*% c(sum(y), t(Z)%*%y); u <- sol[-1]
  e  <- y - sol[1] - u[sire]; Vs1 <- (sum(u^2) + sum(diag(Ci)[-1])*Ve)/s
  Ve1 <- sum(e*y)/(s*n - 1)
  done <- abs(Vs1 - Vs) + abs(Ve1 - Ve) < 1e-9; Vs <- Vs1; Ve <- Ve1; if (done) break
}
cat(sprintf("REML  : Vs %.4f  Ve %.4f  h2 %.3f  (%d EM rounds)\n", Vs, Ve, 4*Vs/(Vs+Ve), it))
stopifnot(abs(Vs - (MSB-MSW)/n) < 1e-4)                      # balanced data: REML = ANOVA
# REML log-likelihood for balanced data, and the test of Vs = 0
ll <- function(Vs, Ve) { L <- Ve + n*Vs
  -.5*((s-1)*log(L) + s*(n-1)*log(Ve) + (s-1)*MSB/L + s*(n-1)*MSW/Ve) }
Ve0 <- var(y); LRT <- 2*(ll(Vs, Ve) - ll(0, Ve0))
cat(sprintf("LRT %.2f, p = %.2g  (half the chi-square(1) tail: Vs = 0 is on the boundary)\n", LRT, .5*pchisq(LRT,1,lower.tail=FALSE)))
t <- Vs/(Vs+Ve); se <- 4*sqrt(2*(1-t)^2*(1+(n-1)*t)^2/(n*(n-1)*(s-1)))
cat(sprintf("Approx. s.e. of h2 (Falconer): %.3f\n", se))
