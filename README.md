# The Fourth Discipline: Ironman Ireland 2022

An R Markdown analysis of transition time in Ironman Ireland 2022. The project derives combined transition time (T1 + T2) from the published total and swim, bike, and run splits, then explores its distribution and associations with finishing time and age group.

## Project contents

- [Analysis source](analysis/ironman_ireland_2022.Rmd) — editable R Markdown.
- [Rendered report](reports/ironman_ireland_2022.html) — supplied HTML report.
- [Package installer](install_packages.R) — installs the packages required by the report.
- [RStudio project](ironman-ireland-transition-analysis.Rproj) — project settings.
- [Data notes](data/README.md) — expected dataset location and sharing reminder.

## Run the analysis

The source data file was not present in the supplied project folder. Obtain it from an authorized source and save it as data/ironman (1).Rdata before knitting. The R Markdown source checks for this file and stops with a clear message if it is missing.

Open the RStudio project file, then run:

```r
source("install_packages.R")
rmarkdown::render("analysis/ironman_ireland_2022.Rmd")
```

You can also install packages manually:

```r
install.packages(c("tidyverse", "lubridate", "hms", "scales", "rmarkdown"))
```

## Analysis summary

The report derives combined transition time as total time minus the swim, bike, and run splits. It presents a transition-time distribution, compares transition time with finishing time, examines variation by age category, and compares split-time correlations with total time.

The report describes a median transition time of about 17.8 minutes and a correlation around 0.53 between transition time and total time. These are descriptive results from this project’s dataset and should be rechecked when rerunning the analysis.

## Interpretation and limitations

Transition time is calculated using total time, so correlating it with total time creates a part-whole association by construction. The correlation and regression should not be interpreted as causal effects or as independent evidence that transition time predicts performance. The source report’s age-group comparisons are descriptive and do not control for other differences between athletes. Confirm the dataset’s provenance, reuse terms, and attribution before sharing it publicly.

## Group project

This analysis was completed as a group project. The rendered report preserves the original member contribution statement. Keep that attribution intact when sharing or adapting the work.
