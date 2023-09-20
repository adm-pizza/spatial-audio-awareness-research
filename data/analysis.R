#install.packages("data.table")
#install.packages("stringi")
#install.packages("stringr")
#install.packages("highr")
#install.packages("RColorBrewer")
#install.packages("knitr")
#install.packages("viridisLite")
library("Hmisc")
library("dplyr")
library("ggpubr")
library("ggplot2")
library("car")
library("ltm")
source(file="corrfile.r")

data = read.csv("compiled_data.csv")
#print(data)
#id,scene,audio,
#sagat_score,performance_score,
#average_time_to_answer,time_in_motion,angle_mean,angle_variance,
#q1,q2,q3,q4,q5,q6,
#likes,dislikes,age,gender,in_tcd,english,hearing_issues,colorblindness

data$qTotal = data$q1 + data$q2 + data$q3 + data$q4 + data$q5 + data$q6

group_by(data, audio) %>%
  summarise(
    count = n(),
    mean = mean(sagat_score, na.rm = TRUE),
    med = median(sagat_score),
    std = sd(sagat_score, na.rm = TRUE),
    IQR = IQR(sagat_score, na.rm = TRUE)
  )

group_by(data, audio) %>%
  summarise(
    count = n(),
    mean = mean(sagat_score, na.rm = TRUE),
    std = sd(sagat_score, na.rm = TRUE),
    IQR = IQR(sagat_score, na.rm = TRUE),
    q1 = mean(q1),
    q2 = mean(q2),
    q3 = mean(q3),
    q4 = mean(q4),
    q5 = mean(q5),
    q6 = mean(q6),
    q = mean(qTotal)
   )

group_by(data, audio) %>%
   summarise(
     count = n(),
     mean = mean(sagat_score, na.rm = TRUE),
     std = sd(sagat_score, na.rm = TRUE),
     IQR = IQR(sagat_score, na.rm = TRUE),
     s1 = sd(q1),
     s2 = sd(q2),
     s3 = sd(q3),
     s4 = sd(q4),
     s5 = sd(q5),
     s6 = sd(q6),
     s = sd(qTotal)
   )

questionnaire = dplyr::select(data, "q1", "q2", "q3", "q4", "q5", "q6")

otherMetrics = dplyr::select(data, "audio", "performance_score", "average_time_to_answer", "time_in_motion", "angle_mean", "angle_variance")

group_by(otherMetrics, audio) %>%
	summarise(
		count = n(),
		perf = mean(performance_score),
		anstime = mean(average_time_to_answer),
		motime = mean(time_in_motion),
		angle = mean(angle_mean),
		angvar = mean(angle_variance)
	)

group_by(otherMetrics, audio) %>%
	summarise(
		count = n(),
		perf = sd(performance_score),
		anstime = sd(average_time_to_answer),
		motime = sd(time_in_motion),
		angle = sd(angle_mean),
		angvar = sd(angle_variance)
	)

spatial = data[data$audio == "Spatial",]
mono = data[data$audio == "Mono",]
effect_size = (mean(spatial$sagat_score)-mean(mono$sagat_score))/sd(data$sagat_score)
print(effect_size)
#X11()
#ggdensity(data$sagat_score, main = "Density plot of SAGAT scores", xlab = "Score")
#hist(data$sagat_score)
#Sys.sleep(Inf)
#shapiro.test(data$sagat_score)
wilcox.test(q1 ~ audio, data = data)
wilcox.test(q2 ~ audio, data = data)
wilcox.test(q3 ~ audio, data = data)
wilcox.test(q4 ~ audio, data = data)
wilcox.test(q5 ~ audio, data = data)
wilcox.test(q6 ~ audio, data = data)
wilcox.test(qTotal ~ audio, data = data)

shapiro.test(data$performance_score)
shapiro.test(data$average_time_to_answer)
shapiro.test(data$time_in_motion)
shapiro.test(data$angle_mean)
shapiro.test(data$angle_variance)


wilcox.test(performance_score ~ audio, data = data)
wilcox.test(average_time_to_answer ~ audio, data = data)
wilcox.test(time_in_motion ~ audio, data = data)
wilcox.test(angle_mean ~ audio, data = data)
wilcox.test(angle_variance ~ audio, data = data)


wilcox.test(sagat_score ~ audio, data = data)

var.test(sagat_score ~ audio, data = data)
var.test(qTotal ~ audio, data = data)
cdata = dplyr::select(data, "sagat_score", "performance_score",
       "average_time_to_answer", "time_in_motion",
       "angle_mean", "angle_variance", "q1", "q2", "q3", "q4", "q5", "q6")

#cdata = select(data, "performance_score", "average_time_to_answer",
 #      "angle_variance", "q3", "q4", "q5", "q6")

#head(cdata,1)

"Correlation matrix:"
#res <- cor(cdata)
#round(res, 2)

#crdata = data[, c("q1", "q2", "q3", "q4", "q5", "q6")]
#cronbach.alpha(crdata)

#res.man <- manova(cbind(q1, q2, q3, q4, q5, q6) ~ audio, data = data)
#summary(res.man)
#summary.aov(res.man)

#save_correlation_matrix(df = data, filename = 'corr.csv', digits = 2, use='lower')

#leveneTest(qTotal ~ audio, data = data)

#res.man <- manova(cbind(q4,angle_variance) ~ audio, data = data)
#summary(res.man)
#HotellingsT2(cbind(q4,angle_variance) ~ audio, data = data)

#X11()

#ggplot(data, aes(x = q4, y = angle_variance, color = audio)) +
 # geom_point()

#ggplot(data=data, aes(x=sagat_score, fill=audio)) + 
#	geom_density(alpha=0.5) +
#	xlab("SAGAT Scores") +ylab("Density") + labs(fill='Audio feedback') +
#	theme_minimal() +
#	scale_x_continuous(breaks=seq(0,10, 2), limits = c(0, 10))



#ggplot(data=data, aes(x=qTotal, fill=audio)) + 
#	geom_density(alpha=0.5) +
#	xlab("Overall presence scores") +ylab("Density") +
#	theme_minimal()
	

#mono = subset(data, audio="Mono")
#spatial = subset(data, audio="Spatial")

#plot(density(mono$sagat_score), col='blue')
#lines(density(spatial$sagat_score), col='red')

#plot(sagat_score ~ audio, data = data, col=c("blue", "red"), ylab = "Audio feedback", xlab = "Overall presence score")#, pch=16, method="stack")
#stripchart( ~ audio, data = data, xlab = "Audio feedback", ylab = "Overall presence score")

#Sys.sleep(Inf)
