## ----setup, include = FALSE---------------------------------------------------
# CRAN policy: at most 2 threads (Polars reads this when rquasar loads)
Sys.setenv(POLARS_MAX_THREADS = 2)
options(rquasar.threads = 2L)
options(cli.unicode = FALSE, useFancyQuotes = FALSE)
# gt tables self-contained: avoids an HTML dependency in the pandoc header
# that some Windows rmarkdown setups write in native encoding (breaks pandoc).
suppressWarnings(suppressMessages({library(knitr); library(gt)}))
try(utils::assignInNamespace("knit_print.gt_tbl", function(x, ...)
  knitr::asis_output(gsub("\u00b2", "2", gsub("\u00a0", " ", as.character(gt::as_raw_html(x))))),
  ns = "gt"), silent = TRUE)
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>"
)

## ----wage1, eval = requireNamespace("wooldridge", quietly = TRUE)-------------
library(rquasar)
data("wage1", package = "wooldridge")

qsr_config()
qsr_data(wage1)
qsr_model(lwage ~ educ + exper + tenure)
qsr_table(caption = "Table 1. Mincer wage equation (wooldridge::wage1)")

## ----data---------------------------------------------------------------------
library(rquasar)

qsr_config(significance_level = 0.05, random_seed = 42)
qsr_data(qsr_survey)

str(qsr_survey[, c("year", "ubigeo", "crop_name", "ingreso_laboral",
                   "education", "indigenous")])

## ----normalize----------------------------------------------------------------
d <- qsr_normalize_text(
  column = "crop_name",
  dictionary = c("coca", "cafe", "cacao", "banana", "arroz"),
  max_dist = 2,
  review = FALSE
)

# dozens of noisy variants collapse to 5 clean categories
table(d$crop_name_clean)

## ----crosswalk----------------------------------------------------------------
d <- qsr_crosswalk(
  column = "ubigeo",
  crosswalk = data.frame(
    old = c("0502", "0602"),
    new = c("0503", "0699")
  ),
  year_column = "year",
  apply_before = 2017
)

table(pre_2017 = d$year < 2017,
      remapped = d$ubigeo_harmonized %in% c("0503", "0699"))

## ----currency-----------------------------------------------------------------
d <- qsr_currency(
  columns = c("ingreso_laboral", "ingreso_total"),
  from_currency = "PEN",
  base_year = 2015
)

head(d[, c("ingreso_laboral", "ingreso_laboral_usd")])

## ----validate-----------------------------------------------------------------
qsr_validate(checks = "survey")

## ----model--------------------------------------------------------------------
qsr_model(log_income ~ education + experience + indigenous)

## ----table--------------------------------------------------------------------
qsr_table(caption = "Table 1. OLS Estimates of Income Determinants")

## ----compare------------------------------------------------------------------
qsr_model(log_income ~ education, name = "bivariate")
qsr_model(log_income ~ education + experience, name = "controls")
qsr_model(log_income ~ education + experience + indigenous, name = "full")
qsr_compare()

## ----decision_log, eval = FALSE-----------------------------------------------
# qsr_decision_log(
#   id = "SURV-D001",
#   title = "Income reference period correction",
#   variable = "ingreso_laboral",
#   waves = "2012 onwards",
#   problem = "Reference period changed from monthly to weekly",
#   evidence = "Mean income drops sharply between adjacent waves",
#   decision = "Rescale post-2012 incomes to a monthly basis",
#   code_ref = "make_qsr_survey.R",
#   impact_n = "None (no observations dropped)",
#   alternative = "Drop the affected waves - rejected: loses coverage"
# )

## ----io, eval = FALSE---------------------------------------------------------
# qsr_read("ENAHO2023.sav", labels = "factor")   # SPSS in, categories as words
# # ... clean / harmonize / deflate ...
# qsr_write(path = "enaho_clean.parquet")         # to a lakehouse
# qsr_write(path = "enaho_clean.dta")             # to Stata for a co-author

## ----guide, eval = FALSE------------------------------------------------------
# qsr_guide("ine_bolivia", year = 2023)
# qsr_guide("inei_peru")

