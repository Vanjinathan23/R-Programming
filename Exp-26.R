data(airquality)

print(is.data.frame(airquality))

aq_ordered <- airquality[order(airquality[,1], airquality[,2]), ]

aq_final <- aq_ordered[, !(names(aq_ordered) %in% c("Solar.R","Wind"))]

print(aq_final)
