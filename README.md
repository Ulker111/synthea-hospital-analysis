# Synthea Hospital: Patients, Visits and Risks in R

Final project of the Data Analytics course (Code Academy, 2026).

Seven years of synthetic hospital data (**24.05.2010 – 24.05.2017**): **132 607 patients**, **1 263 669 doctor visits** and their clinical measurements. The project asks two questions:

1. *What does the data say about the patients' health, and who is most at risk?*
2. *Can the data itself be trusted?*

🖥️ **Live dashboard:** [ulker111.shinyapps.io/synthea-hospital](https://ulker111.shinyapps.io/synthea-hospital/) · 📄 **Analysis:** [`analysis.Rmd`](analysis.Rmd) · 📊 **Slides:** [`presentation.pptx`](presentation.pptx)

> The course dataset is not shared, so this repository contains **code only**: no raw data, no rendered report and no app data. The screenshots below show aggregated results only.

![Dashboard home page](1_home.png)

---

## Dashboard

| Living patients by age and sex | Data quality: the data has an artificial floor |
|---|---|
| ![Descriptive analysis](2_descriptive.png) | ![Anomalies](3_anomalies.png) |
| **Women slightly outnumber men in every age group:** 50 872 women and 48 641 men | **Systolic pressure never goes below 100:** 0 patients at 95–99, but 1 399 at exactly 100 |
| ![Forecast](4_forecast.png) | ![Cardiovascular risk](5_risk.png) |
| **2017 forecast: about 180 026 visits.** On 12 months the model had not seen, the average error was 0.63% | **Risk calculator:** men aged 70+ with severe hypertension have a 6.18% cardiovascular death share, 44× more than the lowest-risk group |

---

## What I did

| Step | Content | Methods |
|---|---|---|
| **1. Data preparation** | Removed unused columns and duplicates; calculated age; grouped visits by type and reason; took the latest of 9 clinical measurements for each patient | `data.table`, `dplyr`, `lubridate` |
| **2. Descriptive analysis** | Age and sex structure, death share by age, causes of death, visits per year, reasons for visits by age, obesity, blood pressure and diabetes in adults | `ggplot2`, `kableExtra` |
| **3. Anomalies** | 15 data quality problems found and handled (deleted, kept and flagged); outliers; traces of synthetic data; the "February effect" | IQR method, z-score |
| **4. Hypotheses** | 5 hypotheses, e.g. *do men die of cardiovascular causes more often than women?* | t-test, chi-square, ANOVA |
| **5. Forecast** | Monthly visits until the end of 2017; cardiovascular death risk by age, sex and blood pressure | `lm(visits ~ trend + month)`, check on unseen data, comparison with simple methods |
| **6. Dashboard** | Interactive Shiny app: filters, tabs for each anomaly, risk calculator, tables with export buttons | `shiny`, `shinythemes`, `DT` |

## Key findings

- **The hospital load is stable:** about **179 000 visits a year** in 2011–2016, while deaths grew by **14.9%** in the same period.
- **Who comes and why:** women aged 20–29 visit the doctor **2× more often** than men of the same age, mainly because of pregnancy.
- **Adults' health:** **62%** of adults are in the obesity range and **74%** have blood pressure above normal.
- **Causes of death:** **60%** of known causes are lung diseases. The cause is recorded for only **42%** of deaths.
- **Risk:** splitting patients into three equal risk groups, **71%** of cardiovascular deaths came from the highest-risk third.
- **Data quality:** 15 problems, e.g. all HbA1c tests written twice (158 166 duplicates), 2 620 visits by 260 patients who are not registered, the same SSN given to different people in 9 653 cases.
- **Hypotheses:** 3 of 5 confirmed, 1 partly confirmed, 1 not confirmed.

## Repository structure

```
├── README.md
├── analysis.Rmd          # full analysis (R Markdown)
├── app.R                 # Shiny dashboard: ui + server (the app itself is in Azerbaijani)
├── presentation.pptx     # project presentation
└── 1_home.png … 5_risk.png   # dashboard screenshots
```

## How to run

The code expects data in the [Synthea](https://github.com/synthetichealth/synthea) format (an open-source synthetic patient generator): `patients.rds`, `encounters.rds` and `observations.rds`, placed in the **same folder** as `analysis.Rmd`.

1. **Report:** open `analysis.Rmd` in RStudio and click **Knit**.
2. **Dashboard:** open `app.R` and click **Run App**. The app reads small summary tables (`kartlar.rds`, `tab_olum.rds`, `risk.rds` and others) created from the report. They are not included here and must be in the same folder as `app.R`. The live version is available at the link above.

Packages: `data.table`, `dplyr`, `lubridate`, `stringr`, `ggplot2`, `kableExtra`, `shiny`, `shinythemes`, `DT`.

## Limitations

The data is synthetic, so the methods are reliable but the clinical numbers do not describe real people: for example, blood pressure does not rise with age and respiratory infections do not increase in winter. This is also why the forecast is so accurate. Hypotheses show differences, not causes.

---

## Azərbaycan dilində qısa

Bu, Code Academy Data Analitika kursunun yekun layihəsidir. Sintetik xəstəxana datasını (132 607 pasiyent, 1 263 669 müraciət, 7 il) R ilə təhlil etdim: deskriptiv təhlil, 15 data keyfiyyəti problemi və anomaliyalar, 5 fərziyyə (t-test, chi-square, ANOVA), 2017-ci il üçün müraciət proqnozu, ürək-damar ölüm riski və Shiny dashboard. Əsas nəticə: müraciət sayı 7 il ərzində sabitdir, ən riskli qrup isə 70 yaşdan yuxarı, ağır hipertoniyası olan kişilərdir.

**Hazırladı:** Ülkər Bayramova · [LinkedIn](https://www.linkedin.com/in/ulkar-bayramova-79bbb0345) · [GitHub](https://github.com/ulker111)
