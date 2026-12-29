# Module 13 - Social effects, epidemics, selection tests, FDR, differential evolution
VD <- 1; VS <- .05; for (rds in c(-.6,0,.6)) { n <- 8; cv <- rds*sqrt(VD*VS)
  cat(sprintf("r(D,S) %+.1f: Var(TBV) = %.2f with %d group mates\n", rds, VD + 2*(n-1)*cv + (n-1)^2*VS, n-1)) }
sir <- function(b, g, N = 1000, I = 1, dt = .05, T = 300) { S <- N-I; pk <- I
  for (t in seq(0,T,dt)) { x <- b*S*I/N*dt; S <- S-x; I <- I+x-g*I*dt; pk <- max(pk,I) }; c(R0=b/g, attack=1-S/N, peak=pk/N) }
print(round(rbind(sir(.3,.1), sir(.15,.1), sir(.08,.1)),3))
fs <- uniroot(function(z) 1-exp(-3*z)-z, c(.1,1))$root; cat("Final-size equation, R0=3:", round(fs,3), "\n")
Dn <- 7; Ds <- 17; Pn <- 2; Ps <- 42                       # McDonald & Kreitman (1991), Drosophila Adh
cat(sprintf("MK: alpha = %.2f, Fisher p = %.4f\n", 1-(Ds*Pn)/(Dn*Ps), fisher.test(matrix(c(Dn,Ds,Pn,Ps),2))$p.value))
set.seed(2); p <- c(runif(900), pnorm(rnorm(100, -3.5))); truth <- rep(0:1, c(900,100))
bh <- p.adjust(p,"BH") < .05; bf <- p < .05/1000
cat(sprintf("Bonferroni: %d found, %d false | BH: %d found, %d false\n", sum(bf), sum(bf&!truth), sum(bh), sum(bh&!truth)))
rast <- function(x) 20 + sum(x^2 - 10*cos(2*pi*x))         # many local optima, best = 0 at (0,0)
pop <- matrix(runif(60,-5,5),30); fit <- apply(pop,1,rast)
for (g in 1:200) for (i in 1:30) { r <- sample((1:30)[-i],3)
  v <- pop[r[1],] + .6*(pop[r[2],]-pop[r[3],]); k <- runif(2) < .9; k[sample(2,1)] <- TRUE
  t <- ifelse(k, v, pop[i,]); f <- rast(t); if (f <= fit[i]) { pop[i,] <- t; fit[i] <- f } }
cat("Differential evolution best:", signif(min(fit),2), "at", round(pop[which.min(fit),],4), "\n")
