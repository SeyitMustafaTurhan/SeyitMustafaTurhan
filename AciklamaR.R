install.packages("readxl")
install.packages("ggplot2")


library(readxl)
library(ggplot2)


TURHAN <- read_excel("SEYIT_FINAL.xlsx")


test_result <- t.test(TURHAN$TTest_X, TURHAN$TTest_Y, var.equal = TRUE)
exact_p <- sprintf("%.10f", test_result$p.value)
cat("Target Birthday P-Value: ", exact_p, "\n")


valid_numbers <- na.omit(TURHAN$Secret_Text)
decoded_text <- intToUtf8(valid_numbers)
cat("\nHidden Information:\n", decoded_text, "\n")


photo_plot <- ggplot(TURHAN, aes(x = Portrait_X, y = Portrait_Y)) +
  geom_point(color = "black", size = 1, alpha = 0.5) +
  theme_void() +
  coord_fixed()

print(photo_plot)


regression_model <- lm(Portrait_Y ~ Portrait_X, data = TURHAN)
print(summary(regression_model))
cat("\n--- GENERATING VISUALIZATION WITH REGRESSION LINE ---\n")
photo_plot_with_regression <- ggplot(TURHAN, aes(x = Portrait_X, y = Portrait_Y)) +
  geom_point(color = "black", size = 1, alpha = 0.5) +
  geom_smooth(method = "lm", color = "blue", se = FALSE, linewidth = 1.2) +
  theme_minimal() + 
  labs(title = "Coordinate Distribution with OLS Regression",
       x = "X Coordinates",
       y = "Y Coordinates") +
  coord_fixed()
print(photo_plot_with_regression)
