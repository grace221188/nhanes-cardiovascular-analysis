# Cardiovascular Risk Factors and Diabetes: An NHANES 2017–2018 Analysis

## Project overview

This project demonstrates an R-based analytical workflow designed for reproducibility, using publicly available data from the US National Health and Nutrition Examination Survey (NHANES) 2017–2018.

**Research question:** Among adults aged 20 years and older, how do measured systolic blood pressure and total cholesterol differ between participants who reported having been told by a health professional that they have diabetes and those who did not?

This is a secondary, cross-sectional analysis. It examines associations and group differences; it cannot establish causation.

## Data source

The analysis uses four public-use NHANES 2017–2018 data files:

- `DEMO_J`: Demographics
- `DIQ_J`: Diabetes questionnaire
- `BPX_J`: Blood pressure examination
- `TCHOL_J`: Total cholesterol laboratory results

**Source:** [CDC/National Center for Health Statistics – NHANES 2017–2018](https://wwwn.cdc.gov/nchs/nhanes/search/DataPage.aspx?Cycle=2017-2018)

The files are joined using `SEQN`, the NHANES participant identifier. The R script downloads the source files when they are not already available locally.

## Project structure

```text
nhanes_cardiovascular_project/
├── R/
│   └── 01_analysis.R
├── data/
│   ├── raw/             # downloaded source files
│   └── processed/       # derived analysis data
├── outputs/
│   ├── figures/
│   ├── tables/
│   └── session_info.txt
├── report/
│   └── interpretation_template.md
├── .gitignore
├── README.md
└── nhanes_cardiovascular_project.Rproj
```

Raw and participant-level processed data are excluded from version control.

## Variables

| Variable | Description | Source |
|---|---|---|
| `SEQN` | Participant identifier | All files |
| `RIDAGEYR` | Age in years | DEMO_J |
| `RIAGENDR` | Sex variable as coded by NHANES | DEMO_J |
| `WTMEC2YR` | Two-year MEC examination weight | DEMO_J |
| `SDMVSTRA` | Survey stratum | DEMO_J |
| `SDMVPSU` | Survey primary sampling unit | DEMO_J |
| `DIQ010` | Whether participant was told they have diabetes | DIQ_J |
| `BPXSY1`–`BPXSY4` | Systolic blood pressure readings | BPX_J |
| `LBXTC` | Total cholesterol (mg/dL) | TCHOL_J |

The participant-level systolic blood pressure measure is calculated as the mean of the available systolic readings. Participants with no available systolic readings retain a missing value.

## Analytical approach

The analysis is restricted to adults aged 20 years and older with a known response to the diabetes-status question.

Diabetes status is defined using `DIQ010`:
- 1 = Yes
- 2 = No

Other response codes are excluded from the two-group comparison.

The analysis includes:

1. Data import, validation and merging using `SEQN`.
2. Data preparation and missing-value assessment.
3. Descriptive statistics by diabetes status.
4. Unweighted Welch two-sample t-tests.
5. Unweighted linear regression models adjusted for age and sex.
6. Survey-design-adjusted estimates and group comparisons.
7. Survey-weighted linear regression models adjusted for age and sex.
8. Regression diagnostic plots.

### Survey design

The survey analysis uses the NHANES examination weight `WTMEC2YR`, together with the strata (`SDMVSTRA`) and primary sampling unit (`SDMVPSU`) variables.

The survey design is constructed before restricting the analysis to adults with known diabetes status. Records with zero examination weights are excluded from the survey design.

The survey-adjusted analyses account for the complex sample design. The unweighted analyses are retained as supplementary exploratory comparisons and should not be interpreted as nationally representative estimates.

## Key findings

The survey-weighted descriptive estimates showed:

| Outcome | No diabetes | Diabetes |
|---|---:|---:|
| Mean systolic blood pressure (mmHg) | 122.6 | 131.9 |
| Mean total cholesterol (mg/dL) | 191.0 | 175.2 |

In survey-weighted regression models adjusted for age and sex:

- Diabetes status was associated with approximately 2.16 mmHg higher systolic blood pressure (95% CI: 0.48 to 3.84).
- Diabetes status was associated with approximately 20.97 mg/dL lower total cholesterol (95% CI: −26.10 to −15.83).

These are adjusted associations, not causal effects. The findings should be interpreted in the context of the cross-sectional study design and the limitations of the available variables.

## Outputs

Running `R/01_analysis.R` generates the following outputs.

**Tables**
- `descriptive_summary.csv`
- `missing_data_summary.csv`
- `model_sample_sizes.csv`
- `regression_results.csv`
- `survey_adjusted_t_tests.csv`
- `survey_design_summary.csv`
- `unweighted_t_tests.csv`
- `weighted_bp_means.csv`
- `weighted_cholesterol_means.csv`

**Figures**
- `systolic_bp_by_diabetes.png`
- `cholesterol_by_diabetes.png`
- `bp_regression_diagnostics.png`
- `cholesterol_regression_diagnostics.png`

The project also saves `session_info.txt`, which records the R environment and package information used for the analysis.

## How to reproduce

1. Install R and preferably RStudio.
2. Download or clone this repository.
3. Open the `.Rproj` file in RStudio.
4. Install the required packages:

```r
install.packages(c(
  "haven",
  "dplyr",
  "ggplot2",
  "readr",
  "tidyr",
  "survey"
))
```

5. Run `R/01_analysis.R` from beginning to end.

The script downloads the source files if necessary, imports and merges the datasets, prepares the analysis variables, conducts the analyses, and saves the resulting tables and figures.

## Limitations

- The study uses cross-sectional data, so temporal relationships and causation cannot be established.
- Diabetes status is based on self-report.
- Missing measurements reduce the number of observations available for individual analyses.
- The regression models adjust for age and sex but do not account for every potential confounder.
- Total cholesterol and systolic blood pressure are risk indicators and should not be interpreted as diagnoses by themselves.
- The findings relate to the NHANES 2017–2018 survey period.

## Ethics and privacy

This project uses publicly available, de-identified NHANES data. No attempt is made to identify participants. Individual-level analysis data are not intended to be uploaded to the repository.

## Author

Nimmy Grace Johny

GitHub: [@grace221188](https://github.com/grace221188)

## Suggested data-source citation

Centers for Disease Control and Prevention, National Center for Health Statistics. National Health and Nutrition Examination Survey, 2017–2018.  
https://wwwn.cdc.gov/nchs/nhanes/search/DataPage.aspx?Cycle=2017-2018
