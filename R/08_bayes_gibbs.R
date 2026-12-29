# Module 8 - Bayesian inference: conjugate update, then a Gibbs sampler
a <- 2; b <- 8; k <- 12; n <- 30                       # prior Beta(2,8); 12 of 30 calves affected
cat(sprintf("Posterior Beta(%d,%d): mean %.3f, 95%% CI %.3f-%.3f\n", a+k, b+n-k, (a+k)/(a+b+n),
            qbeta(.025,a+k,b+n-k), qbeta(.975,a+k,b+n-k)))
# Gibbs sampler for a sire model; flat prior on mu, scaled inverse chi-square on variances
set.seed(7); s <- 60; m <- 12; sire <- gl(s, m); id <- as.integer(sire)
y <- 10 + rnorm(s,0,sqrt(.1))[id] + rnorm(s*m,0,sqrt(.9))
mu <- mean(y); u <- rep(0,s); Vs <- .2; Ve <- 1; nu <- 4; Ss <- .1*(nu-2)/nu; Se <- .9*(nu-2)/nu
keep <- matrix(NA, 6000, 3)
for (g in 1:6000) {
  mu <- rnorm(1, mean(y - u[id]), sqrt(Ve/(s*m)))
  lhs <- m + Ve/Vs; u <- rnorm(s, rowsum(y - mu, id)[,1]/lhs, sqrt(Ve/lhs))
  Vs <- (sum(u^2) + nu*Ss)/rchisq(1, s + nu)
  Ve <- (sum((y - mu - u[id])^2) + nu*Se)/rchisq(1, s*m + nu)
  keep[g,] <- c(mu, Vs, Ve)
}
post <- keep[-(1:1000),]; h2 <- 4*post[,2]/(post[,2] + post[,3])
cat(sprintf("Posterior h2: mean %.3f, median %.3f, 95%% CI %.3f-%.3f (true 0.40)\n",
            mean(h2), median(h2), quantile(h2,.025), quantile(h2,.975)))
cat(sprintf("P(h2 > 0.2 | data) = %.3f\n", mean(h2 > .2)))
r <- acf(h2, plot = FALSE, lag.max = 100)$acf[-1]; cut <- which(r < .05)[1] - 1
cat("Effective sample size ~", round(length(h2)/(1 + 2*sum(r[seq_len(cut)]))), "of", length(h2), "\n")
