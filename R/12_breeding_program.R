# Module 12 - Gain v inbreeding: simulate truncation selection, then optimal contributions
simulate <- function(Ns, Nd = 50, off = 10, h2 = .3, gens = 10) {
  N <- Nd*off; u <- rnorm(N); A <- diag(N); VE <- 1/h2 - 1
  for (g in 1:gens) {
    y <- u + rnorm(N, 0, sqrt(VE)); male <- rep(c(TRUE,FALSE), N/2)
    s <- which(male)[order(-y[male])[1:Ns]]; d <- which(!male)[order(-y[!male])[1:Nd]]
    S <- rep(rep_len(s, Nd), each = off); D <- rep(d, each = off)
    Fs <- diag(A)[S]-1; Fd <- diag(A)[D]-1
    u  <- (u[S]+u[D])/2 + rnorm(N, 0, sqrt(.5*(1-(Fs+Fd)/2)))
    fSD <- A[cbind(S,D)]/2
    An <- (A[S,S]+A[S,D]+A[D,S]+A[D,D])/4; diag(An) <- 1 + fSD; A <- An
  }
  c(sires = Ns, gain = mean(u), F = mean(diag(A)-1))
}
set.seed(9); print(round(t(sapply(c(2,5,10,25), function(k) rowMeans(replicate(20, simulate(k))))), 3))
# Optimal contributions: maximise c'g - lambda c'Ac with sum(c) = 1, c >= 0 (ignores the two-sex constraint)
g <- c(10,9,8.5,6,5); A <- diag(5); A[1,2] <- A[2,1] <- .5; A[1,3] <- A[3,1] <- .25; A[2,3] <- A[3,2] <- .25
ocs <- function(l) { on <- rep(TRUE,5)
  repeat { Ai <- solve(A[on,on]); one <- rep(1,sum(on)); th <- (sum(Ai%*%g[on]) - 2*l)/sum(Ai)
    c <- rep(0,5); c[on] <- Ai %*% (g[on]-th)/(2*l); if (all(c >= -1e-9)) break; on <- on & c > 0 }
  c(lambda = l, round(c,2), merit = sum(c*g), coancestry = drop(t(c)%*%A%*%c)/2) }
print(round(t(sapply(c(1,3,10,50), ocs)),3))
# Gene flow: sires used 2 age classes, dams 3; asymptotic gain = sum(S)/sum(L)
Q <- rbind(c(.25,.25,.5/3,.5/3,.5/3), c(1,0,0,0,0), c(.25,.25,.5/3,.5/3,.5/3), c(0,0,1,0,0), c(0,0,0,1,0))
cat("rows sum to 1:", all(abs(rowSums(Q)-1) < 1e-12), "\n")
x <- c(1,0,0,0,0); for (t in 1:60) x <- drop(Q%*%x)
cat("Long-term share of one-year-old male cohort:", round(x[1],3), " = 1/(Lm+Lf) =", round(1/(1.5+2),3), "\n")
