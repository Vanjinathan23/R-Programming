data(iris)

print(dim(iris))
str(iris)
summary(iris)
print(sapply(iris[,1:4], sd))

print(aggregate(iris[,1:4],
                by = list(Species = iris$Species),
                FUN = function(x) c(mean = mean(x), sd = sd(x))))

print(quantile(iris$Sepal.Length))
print(quantile(iris$Sepal.Width))

iris1 <- iris
iris1$Sepal.Length.Cate <- cut(iris$Sepal.Length,
                               breaks = quantile(iris$Sepal.Length),
                               include.lowest = TRUE)

print(aggregate(iris1[,1:4],
                by = list(Species = iris1$Species,
                          Sepal.Length.Cate = iris1$Sepal.Length.Cate),
                FUN = mean))

print(aggregate(iris1[,1:4],
                by = list(Species = iris1$Species,
                          Sepal.Length.Cate = iris1$Sepal.Length.Cate),
                FUN = mean))

print(with(iris1,
           tapply(Sepal.Length,
                  list(Species, Sepal.Length.Cate),
                  mean)))
