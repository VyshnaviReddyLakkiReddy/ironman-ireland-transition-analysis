required_packages <- c("tidyverse", "lubridate", "hms", "scales", "rmarkdown")
missing_packages <- required_packages[!vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing_packages)) {
  install.packages(missing_packages)
}
