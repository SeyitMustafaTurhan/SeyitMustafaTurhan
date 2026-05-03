install.packages("imager")
install.packages("dplyr")
install.packages("writexl")


library(imager)
library(dplyr)
library(writexl)


img <- load.image("yen.jpg") %>% grayscale()
img_df <- as.data.frame(img)


set.seed(2026)
dark_pixels <- img_df %>% 
  filter(value < 0.4) %>% 
  sample_n(2000, replace = TRUE)


portrait_x <- dark_pixels$x
portrait_y <- max(dark_pixels$y) - dark_pixels$y


target_p <- 0.0028052003
n <- 2000


x_vals <- runif(n, 0, 100)
y_vals <- runif(n, 0, 100)


df <- 2 * n - 2
target_t <- qt(1 - target_p / 2, df)
s_p <- sqrt((var(x_vals) + var(y_vals)) / 2)

mean_x <- mean(x_vals)
mean_y <- mean(y_vals)

target_mean_y <- mean_x - target_t * s_p * sqrt(2 / n)
shift_amount <- target_mean_y - mean_y


y_shifted <- y_vals + shift_amount


info_text <- "University: Ozyegin University (100% Scholarship, Economics)"
ascii_codes <- utf8ToInt(info_text)


text_column <- c(ascii_codes, rep(NA, n - length(ascii_codes)))


final_dataset <- data.frame(
  TTest_X = x_vals,
  TTest_Y = y_shifted,
  Portrait_X = portrait_x,
  Portrait_Y = portrait_y,
  Secret_Text = text_column
)



write_xlsx(final_dataset, "SEYIT_FINAL.xlsx")
cat("SUCCESS: 'SEYIT_FINAL.xlsx' has been created in your working directory!\n")
