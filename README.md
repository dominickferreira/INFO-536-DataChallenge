# INFO 536 Data Challenge: Global Terrorism Database

This repository is the starting point for the team data challenge in INFO 536: Data Science and Public Interest.
The full instructions are in `GTD_Data_Challenge_Team_of_Five.qmd`, which is rendered to HTML in RStudio. The team
fills in the sections below as the work is completed. Role 5 is responsible for this file.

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

The visualization aims to illustrate temporal changes in the
frequency of terrorist attacks across world regions and
identify regional differences and shifts in attack frequency
over time.

### Data Quality Assessment

The data quality assessment will examine the percentage of
missing fatality information across geographic regions and
validate the basic requirements of the analytical workflow.
