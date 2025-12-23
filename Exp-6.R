n <- 50
prime <- rep(TRUE, n)

prime[1] <- FALSE 

for (i in 2:floor(sqrt(n))) {
  if (prime[i]) {
    prime[seq(i*i, n, i)] <- FALSE
  }
}

which(prime)
