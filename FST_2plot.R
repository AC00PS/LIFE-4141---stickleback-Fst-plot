# clear your global environment
rm(list=ls())

# set your working directory
setwd("~/fst_plots")

# Load libraries
library(ggplot2)
library(dplyr)

#edit - whole genome used instead of chr and  top 1% cut-off (99th percentile) drawn as a red line
# one panel per chromosome

# Obse vs Obsm
FST_FILE <- "obse_obsm.windowed.weir.fst"
fst_data <- read.table(FST_FILE, header = TRUE)
cutoff <- quantile(fst_data$MEAN_FST, 0.99)          # edit - top 1% cut-off
cutoff
outliers <- filter(fst_data, MEAN_FST >= cutoff)     # edit windows above the cut-off
nrow(outliers)
table(outliers$CHROM) #produces data for table with outliers 
ggplot(fst_data, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  geom_hline(yintercept = cutoff, color = "red", linetype = "dashed") +   # edit - dashed line showinh cutoff
  facet_wrap(~ CHROM, scales = "free_x") +                                # all chromosomes plotted and not just chr 1
  labs(title = "Fst across the genome: Obse vs Obsm", x = "Position", y = "Mean Fst") +
  theme_minimal()
ggsave("Fst_Obse_vs_Obsm.png", width = 34, height = 18, units = "cm")    # EDIT

# Obse vs Scad
FST_FILE <- "obse_scad.windowed.weir.fst"
fst_data <- read.table(FST_FILE, header = TRUE)
cutoff <- quantile(fst_data$MEAN_FST, 0.99)
cutoff
outliers <- filter(fst_data, MEAN_FST >= cutoff)
nrow(outliers)
table(outliers$CHROM)
ggplot(fst_data, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  geom_hline(yintercept = cutoff, color = "red", linetype = "dashed") +
  facet_wrap(~ CHROM, scales = "free_x") +
  labs(title = "Fst across the genome: Obse vs Scad", x = "Position", y = "Mean Fst") +
  theme_minimal()
ggsave("Fst_Obse_vs_Scad.png", width = 34, height = 18, units = "cm")

# Obse vs Cist
FST_FILE <- "obse_cist.windowed.weir.fst"
fst_data <- read.table(FST_FILE, header = TRUE)
cutoff <- quantile(fst_data$MEAN_FST, 0.99)
cutoff
outliers <- filter(fst_data, MEAN_FST >= cutoff)
nrow(outliers)
table(outliers$CHROM)
ggplot(fst_data, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  geom_hline(yintercept = cutoff, color = "red", linetype = "dashed") +
  facet_wrap(~ CHROM, scales = "free_x") +
  labs(title = "Fst across the genome: Obse vs Cist", x = "Position", y = "Mean Fst") +
  theme_minimal()
ggsave("Fst_Obse_vs_Cist.png", width = 34, height = 18, units = "cm")

# Obsm vs Scad
FST_FILE <- "obsm_scad.windowed.weir.fst"
fst_data <- read.table(FST_FILE, header = TRUE)
cutoff <- quantile(fst_data$MEAN_FST, 0.99)
cutoff
outliers <- filter(fst_data, MEAN_FST >= cutoff)
nrow(outliers)
table(outliers$CHROM)
ggplot(fst_data, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  geom_hline(yintercept = cutoff, color = "red", linetype = "dashed") +
  facet_wrap(~ CHROM, scales = "free_x") +
  labs(title = "Fst across the genome: Obsm vs Scad", x = "Position", y = "Mean Fst") +
  theme_minimal()
ggsave("Fst_Obsm_vs_Scad.png", width = 34, height = 18, units = "cm")

# Obsm vs Cist
FST_FILE <- "obsm_cist.windowed.weir.fst"
fst_data <- read.table(FST_FILE, header = TRUE)
cutoff <- quantile(fst_data$MEAN_FST, 0.99)
cutoff
outliers <- filter(fst_data, MEAN_FST >= cutoff)
nrow(outliers)
table(outliers$CHROM)
ggplot(fst_data, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  geom_hline(yintercept = cutoff, color = "red", linetype = "dashed") +
  facet_wrap(~ CHROM, scales = "free_x") +
  labs(title = "Fst across the genome: Obsm vs Cist", x = "Position", y = "Mean Fst") +
  theme_minimal()
ggsave("Fst_Obsm_vs_Cist.png", width = 34, height = 18, units = "cm")

# Scad vs Cist
FST_FILE <- "scad_cist.windowed.weir.fst"
fst_data <- read.table(FST_FILE, header = TRUE)
cutoff <- quantile(fst_data$MEAN_FST, 0.99)
cutoff
outliers <- filter(fst_data, MEAN_FST >= cutoff)
nrow(outliers)
table(outliers$CHROM)
ggplot(fst_data, aes(x = BIN_START, y = MEAN_FST)) +
  geom_point(alpha = 0.6, color = "steelblue") +
  geom_hline(yintercept = cutoff, color = "red", linetype = "dashed") +
  facet_wrap(~ CHROM, scales = "free_x") +
  labs(title = "Fst across the genome: Scad vs Cist", x = "Position", y = "Mean Fst") +
  theme_minimal()
ggsave("Fst_Scad_vs_Cist.png", width = 34, height = 18, units = "cm")

