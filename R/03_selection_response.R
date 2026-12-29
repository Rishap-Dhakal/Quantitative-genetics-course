# Module 3 - Selection intensity, accuracy, response (theory v simulation)
sel <- function(p) { t <- qnorm(1 - p); i <- dnorm(t)/p; c(p = p, t = t, i = i, k = i*(i - t)) }
print(round(t(sapply(c(.01,.05,.10,.20,.50), sel)), 3))
acc <- list(own      = function(h2) sqrt(h2),
            repeated = function(h2, n, t) sqrt(n*h2/(1 + (n - 1)*t)),
            progeny  = function(h2, n) sqrt(n/(n + (4 - h2)/h2)))
cat("h2 = 0.25: own", acc$own(.25), "| 10 progeny", round(acc$progeny(.25,10),3),
    "| 50 progeny", round(acc$progeny(.25,50),3), "\n")
# Annual gain with different paths: (im*rm + if*rf) * sigmaA / (Lm + Lf)
gain <- function(im, rm, Lm, iff, rf, Lf, sA) (im*rm + iff*rf)*sA/(Lm + Lf)
cat("Young sires, own record :", round(gain(sel(.05)["i"], .5, 2, sel(.5)["i"], .5, 4, 2), 3), "/yr\n")
cat("Progeny-tested sires    :", round(gain(sel(.05)["i"], .88, 5, sel(.5)["i"], .5, 4, 2), 3), "/yr\n")
# Simulation: mass selection, h2 = 0.4
set.seed(1); n <- 1e5; sA <- 2; h2 <- .4; sE <- sqrt(sA^2*(1/h2 - 1))
A <- rnorm(n, 0, sA); P <- A + rnorm(n, 0, sE)
s <- P > quantile(P, .9)
off <- (sample(A[s], n, TRUE) + sample(A[s], n, TRUE))/2 + rnorm(n, 0, sA/sqrt(2))
cat(sprintf("Response: predicted %.3f, simulated %.3f\n", sel(.1)["i"]*sqrt(h2)*sA, mean(off)))
