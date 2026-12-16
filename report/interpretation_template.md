# Results and Interpretation

## 1. Study question

Among adults aged 20 years and older in the NHANES 2017–2018 sample, how do measured systolic blood pressure and total cholesterol differ between participants who reported having been told by a health professional that they have diabetes and those who did not?

This secondary cross-sectional analysis examines differences in two cardiovascular risk indicators according to self-reported diabetes status. It also evaluates whether these associations remain after adjustment for age and sex.

## 2. Dataset and sample

This analysis used publicly available data from the 2017–2018 National Health and Nutrition Examination Survey (NHANES).

Four data files were combined using the participant identifier (`SEQN`):

- DEMO_J: Demographic information
- DIQ_J: Diabetes questionnaire
- BPX_J: Blood pressure examination
- TCHOL_J: Total cholesterol laboratory results

The initial merged dataset contained 9,254 participants. After restricting the sample to adults aged 20 years and older with a known diabetes-status response, the unweighted analytical sample contained 5,393 participants:

- No diabetes: 4,517
- Diabetes: 876

The number of participants with available outcome measurements was:

| Outcome | No diabetes | Diabetes | Total |
|---|---:|---:|---:|
| Systolic blood pressure | 4,044 | 796 | 4,840 |
| Total cholesterol | 3,983 | 792 | 4,775 |

For the survey-design analysis, participants with positive Mobile Examination Centre (MEC) examination weights were retained. The resulting adult survey sample contained 5,098 participants:

- No diabetes: 4,262
- Diabetes: 836

The survey design incorporated examination weights, strata and primary sampling units to account for the complex NHANES sampling structure.

## 3. Descriptive findings

The unweighted descriptive statistics showed differences between the two diabetes-status groups.

| Outcome | Diabetes status | Available observations | Mean | Standard deviation |
|---|---|---:|---:|---:|
| Systolic blood pressure (mmHg) | No diabetes | 4,044 | 125.60 | 19.6 |
| Systolic blood pressure (mmHg) | Diabetes | 796 | 133.89 | 21.1 |
| Total cholesterol (mg/dL) | No diabetes | 3,983 | 190.65 | 40.0 |
| Total cholesterol (mg/dL) | Diabetes | 792 | 174.68 | 44.7 |

Participants reporting diabetes had a higher mean systolic blood pressure than participants reporting no diabetes. In contrast, their mean total cholesterol was lower.

These figures describe the unweighted analytical sample and should be distinguished from the survey-weighted estimates presented later.

## 4. Unweighted statistical comparisons

Welch two-sample t-tests were used to compare the mean outcomes between the two diabetes-status groups. These tests evaluate whether the observed differences between the group means are statistically significant, without assuming equal variances between the groups.

### Systolic blood pressure

The mean systolic blood pressure was 125.60 mmHg in the no-diabetes group and 133.89 mmHg in the diabetes group.

The estimated difference, calculated as no diabetes minus diabetes, was −8.29 mmHg (95% CI: −9.88 to −6.70).

The difference was statistically significant (t = −10.23, df = 1,080.6, p < 0.001).

This indicates that participants reporting diabetes had an approximately 8.29 mmHg higher mean systolic blood pressure than participants reporting no diabetes.

### Total cholesterol

The mean total cholesterol was 190.65 mg/dL in the no-diabetes group and 174.68 mg/dL in the diabetes group.

The estimated difference, calculated as no diabetes minus diabetes, was 15.97 mg/dL (95% CI: 12.62 to 19.33).

The difference was statistically significant (t = 9.34, df = 1,058.2, p < 0.001).

This indicates that participants reporting diabetes had an approximately 15.97 mg/dL lower mean total cholesterol than participants reporting no diabetes.

These unweighted comparisons indicate statistically significant differences in both outcomes. However, they do not account for the complex NHANES sampling design.

## 5. Survey-weighted descriptive estimates and comparisons

NHANES employs a complex multistage sampling design. Therefore, survey weights, strata and primary sampling units were incorporated into the survey-adjusted analyses.

The adult survey sample included 5,098 participants: 4,262 without diabetes and 836 with diabetes.

### Survey-weighted group means

**Systolic blood pressure**

- No diabetes: 122.60 mmHg (SE = 0.49; 95% CI: 121.64–123.56).
- Diabetes: 131.92 mmHg (SE = 0.74; 95% CI: 130.47–133.38).

**Total cholesterol**

- No diabetes: 190.98 mg/dL (SE = 1.67; 95% CI: 187.71–194.25).
- Diabetes: 175.16 mg/dL (SE = 2.99; 95% CI: 169.30–181.02).

### Survey-adjusted comparisons

Survey-adjusted t-tests were conducted to compare the two diabetes-status groups while accounting for the NHANES sampling design.

**Systolic blood pressure**

The estimated difference, calculated as no diabetes minus diabetes, was −9.33 mmHg (95% CI: −10.89 to −7.76).

The difference was statistically significant (t = −12.80, df = 14, p < 0.001).

This indicates that participants reporting diabetes had an approximately 9.33 mmHg higher mean systolic blood pressure than participants reporting no diabetes.

**Total cholesterol**

The estimated difference, calculated as no diabetes minus diabetes, was 15.82 mg/dL (95% CI: 11.49 to 20.14).

The difference was statistically significant (t = 7.84, df = 14, p < 0.001).

This indicates that participants reporting diabetes had an approximately 15.82 mg/dL lower mean total cholesterol than participants reporting no diabetes.

Both survey-adjusted comparisons showed statistically significant differences between the groups.

The survey-weighted comparisons showed the same direction of differences as the unweighted comparisons: higher systolic blood pressure and lower total cholesterol among participants reporting diabetes.

These findings describe differences between groups and do not establish that diabetes caused the observed differences.

## 6. Regression analysis adjusted for age and sex

Linear regression models were used to examine the association between diabetes status and each outcome while adjusting for age and sex.

Both unweighted and survey-weighted regression models were conducted. The survey-weighted regression models were used for the primary adjusted interpretation because they account for the complex NHANES sampling design.

### Systolic blood pressure

In the survey-weighted regression model, diabetes status was associated with an estimated 2.16 mmHg higher systolic blood pressure compared with no diabetes, after adjustment for age and sex.

- Regression coefficient: 2.16 mmHg
- 95% confidence interval: 0.48 to 3.84
- p-value: 0.0159
- Outcome-specific model sample: 4,840

This association was statistically significant at the 0.05 level.

Age was also positively associated with systolic blood pressure, while female sex was associated with a lower estimated systolic blood pressure than male sex in this model.

### Total cholesterol

In the survey-weighted regression model, diabetes status was associated with an estimated 20.97 mg/dL lower total cholesterol compared with no diabetes, after adjustment for age and sex.

- Regression coefficient: −20.97 mg/dL
- 95% confidence interval: −26.10 to −15.83
- p-value: 1.24 × 10⁻⁶
- Outcome-specific model sample: 4,775

This association was statistically significant.

Age was positively associated with total cholesterol in the model. Female sex was also associated with higher estimated total cholesterol than male sex.

### Interpretation of the adjusted models

Adjustment for age and sex changed the estimated association between diabetes status and systolic blood pressure.

In the unweighted regression model, the diabetes coefficient was approximately 0.52 mmHg and was not statistically significant (p = 0.470). In contrast, the survey-weighted regression model produced a coefficient of approximately 2.16 mmHg, which was statistically significant (p = 0.0159).

For total cholesterol, the survey-weighted regression model continued to show a negative association between diabetes status and total cholesterol after adjustment for age and sex.

These findings illustrate that accounting for the survey design can affect statistical estimates and conclusions. The unweighted and survey-weighted regression results should therefore be distinguished when interpreting the findings.

## 7. Overall interpretation

The analysis identified differences in systolic blood pressure and total cholesterol between adults reporting diabetes and those reporting no diabetes in the NHANES 2017–2018 data.

Participants reporting diabetes had higher survey-weighted mean systolic blood pressure and lower survey-weighted mean total cholesterol.

After adjustment for age and sex using survey-weighted regression, diabetes status remained positively associated with systolic blood pressure and negatively associated with total cholesterol.

The lower total cholesterol estimate among participants reporting diabetes should not automatically be interpreted as evidence of a protective relationship. This analysis does not establish why this difference exists. Potential explanations, including differences in lipid-lowering treatment, health behaviours and other clinical characteristics, were not evaluated in these models.

The findings describe statistical associations and do not demonstrate that diabetes caused changes in either outcome.

## 8. Limitations

Several limitations should be considered when interpreting the findings:

- **Cross-sectional design:** The data represent a single survey period and cannot establish temporal order or causation.
- **Self-reported diabetes status:** Diabetes classification is based on participants' reported responses to the NHANES questionnaire.
- **Missing observations:** Not all participants had available blood pressure or cholesterol measurements. The number included therefore differs between outcome analyses.
- **Residual confounding:** The regression models adjust for age and sex but do not account for all potential confounding factors.
- **Unmeasured treatment factors:** Medication use, including lipid-lowering treatment, was not incorporated into the reported regression models.
- **Survey period:** The findings relate to the 2017–2018 NHANES cycle and should not automatically be generalised to current population conditions.
- **Model assumptions:** Regression diagnostic plots showed some departures from ideal residual patterns. These should be considered when interpreting the models; they do not, by themselves, establish that the models are invalid.

## 9. Reproducibility and software environment

The analysis was conducted using RStudio on Windows 11.

The recorded software environment was:

- R version: 4.6.1
- Operating system: Windows 11, 64-bit
- `haven`: 2.6.0
- `dplyr`: 1.2.1
- `ggplot2`: 4.0.3
- `readr`: 2.2.0
- `tidyr`: 1.3.2
- `survey`: 4.5
- `sandwich`: 3.1-3
- `lmtest`: 0.9-40

The analysis script ran from beginning to end in the current project environment and generated the output tables and figures.

A clean-copy reproducibility test has not yet been performed. The exact script execution date was not recorded in the saved session information.

The analysis outputs and software environment are saved within the project structure to support review and reproducibility.

## 10. Conclusion

In this analysis of NHANES 2017–2018 data, adults reporting diabetes had higher mean systolic blood pressure and lower mean total cholesterol than adults reporting no diabetes.

These differences were statistically significant in survey-adjusted comparisons. Survey-weighted regression models adjusted for age and sex also identified a positive association between diabetes status and systolic blood pressure and a negative association between diabetes status and total cholesterol.

The findings illustrate the importance of accounting for complex survey designs and considering potential confounding when analysing population health data. They should be interpreted as cross-sectional associations rather than causal relationships.