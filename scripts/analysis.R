
# ============================================================
# PROJECT: PALMER PENGUINS DATA ANALYSIS
# AUTHOR: Joshua Okorie
# LANGUAGE: R
# ENVIRONMENT: RStudio
# ============================================================


# ============================================================
# SECTION 1: INSTALLING AND LOADING PACKAGES
# ============================================================

# Packages provide additional functions for data analysis.
# tidyverse is a collection of packages used for data science.

# Install packages (only necessary once)
# install.packages("tidyverse")
# install.packages("palmerpenguins")

# Load installed packages
library(tidyverse)
library(palmerpenguins)

# dplyr is part of the tidyverse.
# It can also be loaded independently.
library(dplyr)


# ============================================================
# SECTION 2: LOADING THE DATASET
# ============================================================

# Load the Palmer Penguins dataset

data("penguins")

# Display the dataset
penguins


# ============================================================
# SECTION 3: UNDERSTANDING THE DATASET
# ============================================================

# Display the first six observations

head(penguins)

# Display the number of rows and columns

dim(penguins)

# Display the structure and data types of variables

glimpse(penguins)

# Display summary statistics of the dataset

summary(penguins)


# ============================================================
# SECTION 4: UNDERSTANDING THE VARIABLES
# ============================================================

# Species: Penguin species
# Island: Island where the penguin was observed
# Bill length: Length of the penguin's bill (mm)
# Bill depth: Depth of the penguin's bill (mm)
# Flipper length: Flipper length (mm)
# Body mass: Body mass (g)
# Sex: Biological sex recorded in the dataset
# Year: Year of observation


# ============================================================
# SECTION 5: EXPLORING INDIVIDUAL OBSERVATIONS
# ============================================================

# First observation

penguins[1, ]

# First ten observations

head(penguins, 10)

# Extract the species column

penguins$species

# Extract the island column

penguins$island

# Extract the body mass column

penguins$body_mass_g


# ============================================================
# SECTION 6: EXPLORING CATEGORICAL VARIABLES
# ============================================================

# Count the number of penguins belonging to each species

count(penguins, species)

# Count the number of penguins on each island

count(penguins, island)


# ============================================================
# SECTION 7: EXPLORING NUMERICAL VARIABLES
# ============================================================

# Calculate the mean body mass

mean(penguins$body_mass_g)

# Calculate the mean body mass excluding missing values

mean(penguins$body_mass_g, na.rm = TRUE)

# Calculate the mean flipper length

mean(penguins$flipper_length_mm, na.rm = TRUE)

# Calculate the mean bill length

mean(penguins$bill_length_mm, na.rm = TRUE)

# Calculate the mean bill depth

mean(penguins$bill_depth_mm, na.rm = TRUE)


# ============================================================
# SECTION 8: UNDERSTANDING MISSING VALUES
# ============================================================

# Display body mass values

penguins$body_mass_g

# Calculate the mean without removing missing values

mean(penguins$body_mass_g)

# Calculate the mean while removing missing values

mean(penguins$body_mass_g, na.rm = TRUE)

# Check which body mass observations are missing

is.na(penguins$body_mass_g)

# Count missing body mass observations

sum(is.na(penguins$body_mass_g))

# Count missing values across all columns

colSums(is.na(penguins))


# ============================================================
# SECTION 9: BASIC DATA EXPLORATION FINDINGS
# ============================================================

# Total number of observations

nrow(penguins)

# Total number of variables

ncol(penguins)

# Number of observations belonging to each species

count(penguins, species)

# Number of observations belonging to each island

count(penguins, island)

# Average body mass excluding missing values

mean(penguins$body_mass_g, na.rm = TRUE)


# ============================================================
# SECTION 10: LEARNING NOTES
# ============================================================

# library():
# Loads an installed R package.

# head():
# Displays the first observations in a dataset.

# dim():
# Returns the number of rows and columns.

# glimpse():
# Displays the structure of a dataset.

# summary():
# Provides summary information about variables.

# count():
# Counts observations belonging to different categories.

# mean():
# Calculates the arithmetic average.

# na.rm = TRUE:
# Removes missing values when performing a calculation.

# is.na():
# Identifies missing values.

# sum():
# Calculates the sum of numerical values.
# When applied to TRUE/FALSE results, TRUE is counted as 1.

# colSums():
# Calculates column-wise sums.


# ============================================================
# END OF COMPLETED LEARNING RECORD
# NEXT TOPIC: GROUP_BY() AND SUMMARISE()
# ============================================================

