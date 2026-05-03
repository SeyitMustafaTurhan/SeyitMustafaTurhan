# Get to Know Me: A Data Science Project

This repository contains a reverse-engineered data project built in R. Instead of a standard text biography, I encoded my personal information, a portrait, and my birth date directly into a custom dataset.

### Project Contents

* **Birthday as a P-Value:** The dataset is engineered so that running a strict T-Test on specific coordinate arrays yields an exact p-value corresponding to my birth date (0.0028052003).
* **Coordinate Portrait:** Two columns contain coordinate data that, when plotted as a scatter plot, generate a sketch of my portrait overlaid with an OLS linear regression line.
* **ASCII Encoded Text:** Personal details regarding my education and interests are encoded as ASCII integers within the data frame.

### Prerequisites

To execute the scripts, you need R installed along with the following packages:
* `imager`
* `dplyr`
* `readxl`
* `writexl`
* `ggplot2`

### Execution Steps

1. **Generate the Dataset:** Run the `datasetR.R` script. Ensure you have your source image in the working directory. This will process the image, perform the mathematical reverse-engineering for the T-Test, encode the ASCII text, and output the `SEYIT_FINAL.xlsx` file.
2. **Analyze and Decode:** Run the `AciklamaR.R` script. This script reads the generated Excel file, decodes the ASCII text to the console, performs the T-Test to verify the p-value, and generates the data visualization with the regression line.
