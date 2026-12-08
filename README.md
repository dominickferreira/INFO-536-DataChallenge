# INFO 536 Data Challenge: Global Terrorism Database

This repository presents a collaborative analysis of the Global
Terrorism Database for INFO 536: Data Science and Public Interest.
The project examines spatial and temporal patterns of terrorist
attacks while demonstrating a collaborative and reproducible
data science workflow using Git and GitHub.

## Owner and Roles

| Role | Team member | Branch |
|:-----|:------------|:-------|
| 1: Wrangling | Aarush Narang | `role1-wrangle` |
| 2: Summary | Manasvi Reddy Potla | `role2-summary` |
| 3: Plot | Dominick Ferreira | `role3-plot` |
| 4: Checks | Kayla Smith | `role4-checks` |
| 5: Documentation | Yeji Jeon | `role5-docs` |

Repository owner: Dominick Ferreira

## Question

How did the number of terrorist attacks, reported fatalities, and
the proportion of successful attacks vary across world regions
and decades?

This analysis aims to identify spatial and temporal patterns in
terrorist attacks by examining their frequency, fatalities,
and success rates.

## Dataset

The analysis utilizes `gtd_sample.csv`, a sample of the Global
Terrorism Database containing 5,000 recorded terrorist attacks
across 12 world regions between 1970 and 2017. Each observation
represents an individual attack.

## Data Dictionary

## Cleaned Dataset 
| Variable | Description |
|----------|-------------|
| iyear | Year of the attack |
| region_txt | Geographic region where the attack occurred |
| country_txt | Country where the attack occurred |
| attacktype1_txt | Primary type of attack |
| nkill | Number of people killed in the attack |
| success | Indicator of whether the attack was successful (1 = yes, 0 = no) |
| decade | Decade derived from iyear, such as "1990s" |

## Aggregated Dataset

| Variable | Description |
|---|---|
| region_txt | Geographic region |
| decade | Decade of observation |
| n_attacks | Number of recorded attacks per region and decade |
| total_killed | Sum of reported fatalities, excluding missing values |
| success_rate | Proportion of successful attacks, excluding missing success values |

### Data Quality Assessment

| Variable | Description |
|---|---|
| region_txt | Geographic region |
| pct_missing_nkill | Percentage of attacks with missing fatality information |

## Methodology

### Data Wrangling

The original dataset is processed to retain observations with
non-missing year information and relevant variables. A decade
variable is derived by grouping attack years into ten-year
intervals.

### Statistical Summary

The cleaned dataset is aggregated by region and decade to
calculate attack frequency, total reported fatalities, and
the proportion of successful attacks. Missing fatality and
success values are excluded from their respective calculations.

### Visualization

A multi-line chart is developed using `ggplot2` to visualize
temporal changes in the number of terrorist attacks across
world regions. The chart presents decades on the horizontal
axis and the number of recorded attacks on the vertical axis,
with each geographic region represented by a distinct colored
line. The visualization, stored as `attacks_plot`, facilitates
the identification and comparison of regional trends and
changes in the geographical distribution of recorded attacks
over time.

### Data Quality Assessment

The data quality assessment will examine the percentage of
missing fatality information across geographic regions and
validate the basic requirements of the analytical workflow.

## Interpretation

The regional attack counts indicate substantial spatial and
temporal variations in recorded terrorist activities, with
the most pronounced increases in the Middle East and North
Africa and South Asia between the 2000s and 2010s. The number
of recorded attacks increased from 244 to 904 in the Middle
East and North Africa and from 242 to 822 in South Asia during
this period. The summary statistics indicate that Sub-Saharan
Africa recorded the highest cumulative number of reported
fatalities despite having substantially fewer attacks than
these two regions. Attack success rates also varied across
regions and decades, with South Asia experiencing a decline
from 93.0% in the 2000s to 85.6% in the 2010s.

However, regional differences in missing fatality information,
particularly in Central America and the Caribbean, where
27.4% of fatality observations are missing, may limit the
comparability of reported fatality totals.