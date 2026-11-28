model <- lm(active_round_duration_s ~ opening_kill_seconds + winner_side, data = df)
summary(model)

# Confirm normality of residuals
hist(model$residuals, main = "Model Residuals", xlab = "Residual",
     col = "#FF0000", right = F)

# Confirm equal variance and linearity
plot(model$fitted.values, model$residuals, xlab = "Fitted Values",
     ylab = "Residuals", main = "Residual Plot", pch = 20)
abline(h = 0, col = "#FF0000")

summary(model)

summary(model)$adj.r.squared

df$yhat <- model$fitted.values

library(ggplot2)

ggplot(df, aes(x = opening_kill_seconds, y = active_round_duration_s, col = winner_side, shape = winner_side)) +
  geom_point() + xlab("Opening Kill (s)") + ylab("Active Round Duration (s)") +
  labs(col = "Winning Side", shape = "Winning Side") + ggtitle("Active Round Duration by Opening Kill Timing and Winning Side") +
  theme_classic() + scale_color_manual(values = c("#5d79ae", "#eda338")) +
  geom_line(aes(y = yhat))
