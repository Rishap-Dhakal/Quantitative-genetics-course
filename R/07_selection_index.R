# Module 7 - Multi-trait selection index
# Trait 1: yearling weight, Trait 2: fat depth (illustrative parameters, not from any breed)
sp <- c(20, 1.5); h2 <- c(.35, .30); rp <- .30; rg <- .40
P <- diag(sp) %*% matrix(c(1,rp,rp,1),2) %*% diag(sp)
sg <- sp*sqrt(h2); G <- diag(sg) %*% matrix(c(1,rg,rg,1),2) %*% diag(sg)
v <- c(1.0, -3.0)                                      # $ per unit
idx <- function(b, i = 1) { sI <- sqrt(drop(t(b)%*%P%*%b)); c(sI = i*sI, resp = i*drop(t(b)%*%G)/sI) }
b <- solve(P, G %*% v)
cat("Index weights b = P^-1 G v:", round(b,3), "\n")
sH <- sqrt(drop(t(v)%*%G%*%v)); r <- idx(b)
cat(sprintf("Response per unit i: $%.2f; weight %+.2f, fat %+.3f; index accuracy %.3f\n", r[1], r[2], r[3], r[1]/sH))
stopifnot(all.equal(unname(r[1]), sum(v*r[2:3])))      # $ response = sum of economic value x trait response
b1 <- c(1,0); r1 <- idx(b1)
cat(sprintf("Weight only        : $%.2f; weight %+.2f, fat %+.3f\n", sum(v*r1[2:3]), r1[2], r1[3]))
# Desired gains: any weight gain with zero change in fat
bd <- solve(G, c(1, 0)); rd <- idx(bd)
cat(sprintf("Restricted (fat=0) : $%.2f; weight %+.2f, fat %+.3f\n", sum(v*rd[2:3]), rd[2], rd[3]))
# If EBVs are multi-trait BLUP, simply weight them by economic values: I = v'EBV
