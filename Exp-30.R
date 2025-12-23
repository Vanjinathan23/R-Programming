data(iris)

set.seed(123)
index <- sample(1:nrow(iris), 0.8 * nrow(iris))

train <- iris[index, ]
test <- iris[-index, ]

library(nnet)

model <- multinom(Species ~ Petal.Length + Petal.Width, data = train)

probabilities <- predict(model, test, type = "probs")
print(probabilities)

predicted <- predict(model, test)

confusion_matrix <- table(Actual = test$Species, Predicted = predicted)
print(confusion_matrix)
