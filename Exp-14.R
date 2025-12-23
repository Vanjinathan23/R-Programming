df<-read.csv("C:\\Users\\vanji\\OneDrive\\Desktop\\New folder\\Age.csv")
df
x <- df$age

# Step 3: Compute statistics as before
mean_x   <- mean(x)
median_x <- median(x)
var_x    <- var(x)
sd_x     <- sd(x)
range_x  <- range(x)

mean_x; median_x; var_x; sd_x; range_x

#------------------------------------Write results back to a CSV (optional)
results <- data.frame(
  mean   = mean_x,
  median = median_x,
  var    = var_x,
  sd     = sd_x,
  min    = range_x[1],
  max    = range_x[2]
)

write.csv(results, "summary_results.csv", row.names = FALSE)  # creates a new CSV 
print("Created")