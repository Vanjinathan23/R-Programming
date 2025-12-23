a1 <- array(c(1,2,3,4,5,6), dim = c(2,3))
a2 <- array(c(7,8,9,10,11,12), dim = c(2,3))
a3 <- array(c(13,14,15,16,17,18), dim = c(2,3))

result <- rbind(a1[1, ], a2[1, ], a3[1, ])

print(result)
