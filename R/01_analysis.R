
# Cardiovascular Risk Factors and Diabetes
# NHANES 2017-2018
#
# Reproducible analysis:
# 1. Data import and preparation
# 2. Unweighted exploratory analysis
# 3. NHANES survey-weighted analysis
# 4. Multiple regression
# 5. Model diagnostics
#
# Run this script from the repository root.

# 1. Packages -------------------------------------------------------------

required_packages <- c(
  "haven",
  "dplyr",
  "ggplot2",
  "readr",
  "tidyr",
  "survey"
)

missing_packages <- required_packages[
  !vapply(
    required_packages,
    requireNamespace,
    logical(1),
    quietly = TRUE
  )
]

if (length(missing_packages) > 0) {
  stop(
    "Please install these packages first: ",
    paste(missing_packages, collapse = ", "),
    "\nRun install.packages(c(",
    paste(sprintf('"%s"', missing_packages), collapse = ", "),
    "))"
  )
}

library(haven)
library(dplyr)
library(ggplot2)
library(readr)
library(tidyr)
library(survey)

# 2. Create project folders -----------------------------------------------

dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)
dir.create("data/processed", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/figures", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/tables", recursive = TRUE, showWarnings = FALSE)

# 3. Download NHANES source files -----------------------------------------

base_url <- paste0(
  "https://wwwn.cdc.gov/Nchs/Data/Nhanes/Public/2017/DataFiles"
)

file_names <- c("DEMO_J", "DIQ_J", "BPX_J", "TCHOL_J")

for (file_name in file_names) {
  
  destination <- file.path(
    "data/raw",
    paste0(file_name, ".xpt")
  )
  
  if (!file.exists(destination)) {
    
    download.file(
      url = paste0(base_url, "/", file_name, ".xpt"),
      destfile = destination,
      mode = "wb"
    )
  }
  
  if (!file.exists(destination)) {
    stop("Download failed: ", destination)
  }
}

# 4. Import source datasets ------------------------------------------------

DEMO <- read_xpt("data/raw/DEMO_J.xpt")
DIQ <- read_xpt("data/raw/DIQ_J.xpt")
BPX <- read_xpt("data/raw/BPX_J.xpt")
TCHOL <- read_xpt("data/raw/TCHOL_J.xpt")

# 5. Check participant identifiers ----------------------------------------

source_datasets <- list(
  DEMO = DEMO,
  DIQ = DIQ,
  BPX = BPX,
  TCHOL = TCHOL
)

for (dataset_name in names(source_datasets)) {
  
  dataset <- source_datasets[[dataset_name]]
  
  if (!"SEQN" %in% names(dataset)) {
    stop(dataset_name, " does not contain SEQN.")
  }
  
  if (anyDuplicated(dataset$SEQN) > 0) {
    stop("Duplicate SEQN values found in ", dataset_name)
  }
  
  if (anyNA(dataset$SEQN)) {
    stop("Missing SEQN values found in ", dataset_name)
  }
}

# 6. Select variables and merge datasets ----------------------------------

demo_selected <- DEMO %>%
  dplyr::select(
    SEQN,
    RIDAGEYR,
    RIAGENDR,
    WTMEC2YR,
    SDMVSTRA,
    SDMVPSU
  )

diabetes_selected <- DIQ %>%
  dplyr::select(SEQN, DIQ010)

bp_selected <- BPX %>%
  dplyr::select(
    SEQN,
    BPXSY1,
    BPXSY2,
    BPXSY3,
    BPXSY4
  )

chol_selected <- TCHOL %>%
  dplyr::select(SEQN, LBXTC)

analysis_data <- demo_selected %>%
  left_join(diabetes_selected, by = "SEQN") %>%
  left_join(bp_selected, by = "SEQN") %>%
  left_join(chol_selected, by = "SEQN")

if (nrow(analysis_data) != nrow(DEMO)) {
  stop("The merged dataset row count differs from DEMO.")
}

if (anyDuplicated(analysis_data$SEQN) > 0) {
  stop("Duplicate participant IDs found after merging.")
}

# 7. Calculate mean systolic blood pressure -------------------------------

analysis_data <- analysis_data %>%
  mutate(
    mean_systolic_bp = rowMeans(
      as.matrix(
        dplyr::select(
          .,
          BPXSY1,
          BPXSY2,
          BPXSY3,
          BPXSY4
        )
      ),
      na.rm = TRUE
    ),
    mean_systolic_bp = ifelse(
      is.nan(mean_systolic_bp),
      NA_real_,
      mean_systolic_bp
    )
  )

# 8. Create adult analysis dataset ----------------------------------------

adult_data <- analysis_data %>%
  filter(
    RIDAGEYR >= 20,
    DIQ010 %in% c(1, 2)
  ) %>%
  mutate(
    diabetes_status = factor(
      DIQ010,
      levels = c(2, 1),
      labels = c("No diabetes", "Diabetes")
    ),
    sex = factor(
      RIAGENDR,
      levels = c(1, 2),
      labels = c("Male", "Female")
    )
  )

# 9. Missing data summary -------------------------------------------------

missing_summary <- tibble(
  variable = c(
    "RIDAGEYR",
    "DIQ010",
    "mean_systolic_bp",
    "LBXTC",
    "WTMEC2YR",
    "SDMVSTRA",
    "SDMVPSU"
  ),
  missing_n = vapply(
    c(
      "RIDAGEYR",
      "DIQ010",
      "mean_systolic_bp",
      "LBXTC",
      "WTMEC2YR",
      "SDMVSTRA",
      "SDMVPSU"
    ),
    function(variable) {
      sum(is.na(analysis_data[[variable]]))
    },
    numeric(1)
  )
)

write_csv(
  missing_summary,
  "outputs/tables/missing_data_summary.csv"
)

# 10. Unweighted descriptive summaries ------------------------------------

descriptive_summary <- adult_data %>%
  group_by(diabetes_status) %>%
  summarise(
    participants = n(),
    bp_available_n = sum(!is.na(mean_systolic_bp)),
    bp_mean = mean(mean_systolic_bp, na.rm = TRUE),
    bp_sd = sd(mean_systolic_bp, na.rm = TRUE),
    cholesterol_available_n = sum(!is.na(LBXTC)),
    cholesterol_mean = mean(LBXTC, na.rm = TRUE),
    cholesterol_sd = sd(LBXTC, na.rm = TRUE),
    .groups = "drop"
  )

write_csv(
  descriptive_summary,
  "outputs/tables/descriptive_summary.csv"
)

print(descriptive_summary)

# 11. Unweighted Welch t-tests --------------------------------------------

bp_test <- t.test(
  mean_systolic_bp ~ diabetes_status,
  data = adult_data
)

chol_test <- t.test(
  LBXTC ~ diabetes_status,
  data = adult_data
)

unweighted_tests <- tibble(
  outcome = c("Systolic blood pressure", "Total cholesterol"),
  t_statistic = c(
    unname(bp_test$statistic),
    unname(chol_test$statistic)
  ),
  degrees_freedom = c(
    unname(bp_test$parameter),
    unname(chol_test$parameter)
  ),
  p_value = c(
    bp_test$p.value,
    chol_test$p.value
  ),
  ci_lower = c(
    bp_test$conf.int[1],
    chol_test$conf.int[1]
  ),
  ci_upper = c(
    bp_test$conf.int[2],
    chol_test$conf.int[2]
  )
)

write_csv(
  unweighted_tests,
  "outputs/tables/unweighted_t_tests.csv"
)

# 12. Unweighted multiple regression --------------------------------------

bp_model <- lm(
  mean_systolic_bp ~ diabetes_status + RIDAGEYR + sex,
  data = adult_data
)

chol_model <- lm(
  LBXTC ~ diabetes_status + RIDAGEYR + sex,
  data = adult_data
)

# 13. Prepare MEC survey analysis -----------------------------------------

# Retain participants with positive MEC examination weights.
# The full positive-weight MEC sample is used to define the design
# before restricting the design to eligible adults.

mec_data <- analysis_data %>%
  filter(WTMEC2YR > 0)

nhanes_design <- svydesign(
  ids = ~SDMVPSU,
  strata = ~SDMVSTRA,
  weights = ~WTMEC2YR,
  nest = TRUE,
  data = mec_data
)

adult_survey_design <- subset(
  nhanes_design,
  RIDAGEYR >= 20 & DIQ010 %in% c(1, 2)
)

adult_survey_design <- update(
  adult_survey_design,
  diabetes_status = factor(
    DIQ010,
    levels = c(2, 1),
    labels = c("No diabetes", "Diabetes")
  ),
  sex = factor(
    RIAGENDR,
    levels = c(1, 2),
    labels = c("Male", "Female")
  )
)

# 14. Survey-weighted descriptive estimates -------------------------------

bp_weighted_means <- svyby(
  ~mean_systolic_bp,
  ~diabetes_status,
  design = adult_survey_design,
  FUN = svymean,
  na.rm = TRUE,
  vartype = c("se", "ci")
)

chol_weighted_means <- svyby(
  ~LBXTC,
  ~diabetes_status,
  design = adult_survey_design,
  FUN = svymean,
  na.rm = TRUE,
  vartype = c("se", "ci")
)

write_csv(
  as.data.frame(bp_weighted_means),
  "outputs/tables/weighted_bp_means.csv"
)

write_csv(
  as.data.frame(chol_weighted_means),
  "outputs/tables/weighted_cholesterol_means.csv"
)

# 15. Survey-adjusted group comparisons -----------------------------------

bp_svy_test <- svyttest(
  mean_systolic_bp ~ factor(DIQ010),
  design = adult_survey_design
)

chol_svy_test <- svyttest(
  LBXTC ~ factor(DIQ010),
  design = adult_survey_design
)

survey_tests <- tibble(
  outcome = c("Systolic blood pressure", "Total cholesterol"),
  t_statistic = c(
    unname(bp_svy_test$statistic),
    unname(chol_svy_test$statistic)
  ),
  degrees_freedom = c(
    unname(bp_svy_test$parameter),
    unname(chol_svy_test$parameter)
  ),
  p_value = c(
    bp_svy_test$p.value,
    chol_svy_test$p.value
  ),
  mean_difference = c(
    unname(bp_svy_test$estimate),
    unname(chol_svy_test$estimate)
  ),
  ci_lower = c(
    bp_svy_test$conf.int[1],
    chol_svy_test$conf.int[1]
  ),
  ci_upper = c(
    bp_svy_test$conf.int[2],
    chol_svy_test$conf.int[2]
  )
)

write_csv(
  survey_tests,
  "outputs/tables/survey_adjusted_t_tests.csv"
)

# 16. Survey-weighted multiple regression -------------------------------

bp_survey_model <- svyglm(
  mean_systolic_bp ~ diabetes_status + RIDAGEYR + sex,
  design = adult_survey_design
)

chol_survey_model <- svyglm(
  LBXTC ~ diabetes_status + RIDAGEYR + sex,
  design = adult_survey_design
)

# 17. Export regression coefficients and confidence intervals ------------

extract_model_results <- function(model, model_name) {
  
  coefficients <- as.data.frame(coef(summary(model)))
  coefficients$term <- rownames(coefficients)
  rownames(coefficients) <- NULL
  
  confidence_intervals <- as.data.frame(confint(model))
  confidence_intervals$term <- rownames(confidence_intervals)
  rownames(confidence_intervals) <- NULL
  
  names(confidence_intervals)[1:2] <- c(
    "ci_lower",
    "ci_upper"
  )
  
  result <- dplyr::left_join(
    coefficients,
    confidence_intervals,
    by = "term"
  )
  
  result$model <- model_name
  
  result
}

regression_results <- bind_rows(
  extract_model_results(bp_model, "Unweighted BP"),
  extract_model_results(chol_model, "Unweighted cholesterol"),
  extract_model_results(bp_survey_model, "Survey-weighted BP"),
  extract_model_results(chol_survey_model, "Survey-weighted cholesterol")
)

write_csv(
  regression_results,
  "outputs/tables/regression_results.csv"
)

# 18. Model sample sizes and survey design degrees of freedom -----------

model_sample_sizes <- tibble(
  model = c(
    "Unweighted BP",
    "Unweighted cholesterol",
    "Survey-weighted BP",
    "Survey-weighted cholesterol"
  ),
  observations = c(
    nobs(bp_model),
    nobs(chol_model),
    nobs(bp_survey_model),
    nobs(chol_survey_model)
  )
)

write_csv(
  model_sample_sizes,
  "outputs/tables/model_sample_sizes.csv"
)

survey_design_summary <- tibble(
  positive_weight_MEC_sample = nrow(mec_data),
  adult_survey_sample = nrow(adult_survey_design$variables),
  survey_design_degrees_freedom = degf(adult_survey_design)
)

write_csv(
  survey_design_summary,
  "outputs/tables/survey_design_summary.csv"
)

# 19. Visualisations ------------------------------------------------------

bp_plot <- ggplot(
  adult_data,
  aes(
    x = diabetes_status,
    y = mean_systolic_bp
  )
) +
  geom_boxplot(na.rm = TRUE) +
  labs(
    title = "Systolic blood pressure by diabetes status",
    x = "Self-reported diabetes status",
    y = "Mean systolic blood pressure (mmHg)"
  ) +
  theme_minimal()

ggsave(
  "outputs/figures/systolic_bp_by_diabetes.png",
  plot = bp_plot,
  width = 7,
  height = 5,
  dpi = 300
)

chol_plot <- ggplot(
  adult_data,
  aes(
    x = diabetes_status,
    y = LBXTC
  )
) +
  geom_boxplot(na.rm = TRUE) +
  labs(
    title = "Total cholesterol by diabetes status",
    x = "Self-reported diabetes status",
    y = "Total cholesterol (mg/dL)"
  ) +
  theme_minimal()

ggsave(
  "outputs/figures/cholesterol_by_diabetes.png",
  plot = chol_plot,
  width = 7,
  height = 5,
  dpi = 300
)

# 20. Regression diagnostic plots -----------------------------------------

png(
  "outputs/figures/bp_regression_diagnostics.png",
  width = 1200,
  height = 1200,
  res = 150
)

par(mfrow = c(2, 2))
plot(bp_survey_model)
par(mfrow = c(1, 1))
dev.off()

png(
  "outputs/figures/cholesterol_regression_diagnostics.png",
  width = 1200,
  height = 1200,
  res = 150
)

par(mfrow = c(2, 2))
plot(chol_survey_model)
par(mfrow = c(1, 1))
dev.off()

# 21. Save local processed data -------------------------------------------

write_csv(
  analysis_data,
  "data/processed/analysis_data.csv"
)

# 22. Record reproducibility information ---------------------------------

writeLines(
  capture.output(sessionInfo()),
  "outputs/session_info.txt"
)

message("Analysis completed. Review the outputs/ folder.")
