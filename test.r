library(ggplot2)
library(dplyr)

df <- read.csv("data.csv", header = TRUE)

df2 <- df %>%
  group_by(variant) %>%
  summarise(time_s = mean(time_s))

baseline <- df2$time_s[1]
df2$overhead <- (df2$time_s / baseline - 1) * 100

ggplot(df2, aes(x = variant, y = overhead)) +
  geom_bar(stat = "identity", fill = "#4C72B0") +
  geom_text(aes(label = paste0("+", round(overhead, 1), "%")),
    vjust = -0.5, size = 3.5
  ) +
  labs(
    title = "Micro",
    x = "Benchmark",
    y = "Variação (%)"
  ) +
  theme_minimal()
