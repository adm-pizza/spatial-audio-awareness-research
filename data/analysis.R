library("dplyr")
library("ggpubr")

data = read.csv("compiled_data.csv")
#print(data)

group_by(data, audio) %>%
  summarise(
    count = n(),
    median = median(sagat_score, na.rm = TRUE),
    std = sd(sagat_score, na.rm = TRUE),
    IQR = IQR(sagat_score, na.rm = TRUE)
  )

#X11()
#ggdensity(data$sagat_score, main = "Density plot of SAGAT scores", xlab = "Score")
#hist(data$sagat_score)
#Sys.sleep(Inf)
shapiro.test(data$sagat_score)

wilcox.test(sagat_score ~ audio, data = data)

var.test(sagat_score ~ audio, data = data)

cdata = select(data, "sagat_score", "performance_score",
       "average_time_to_answer", "time_in_motion",
       "angle_mean", "angle_variance")

"Correlation matrix:"
res <- cor(cdata)
round(res, 2)
