sample_letters <- sample(LETTERS, 20, replace = TRUE)

letter_factor <- factor(sample_letters)

print(levels(letter_factor)[1:5])
