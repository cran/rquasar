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
  comment = "#>",
  eval = requireNamespace("survey", quietly = TRUE)
)

## ----data---------------------------------------------------------------------
library(rquasar)
data(api, package = "survey")   # loads apistrat, apiclus1, apisrs, ...

# apistrat: a stratified sample with sampling weights (pw), strata (stype),
# and finite-population correction (fpc)
str(apistrat[, c("api00", "meals", "ell", "pw", "stype", "fpc")])

## ----design-------------------------------------------------------------------
qsr_config()
qsr_data(apistrat)
qsr_validate(checks = "survey")

# Stratified by school type, weighted by pw, with the FPC:
qsr_svydesign(strata = "stype", weights = "pw", fpc = "fpc")

## ----tab----------------------------------------------------------------------
qsr_tabulate(by = "stype", measure = "api00", stat = "mean", se = TRUE, digits = 1)

## ----check--------------------------------------------------------------------
des <- survey::svydesign(ids = ~1, strata = ~stype, weights = ~pw,
                         fpc = ~fpc, data = apistrat)
as.data.frame(survey::svyby(~api00, ~stype, des, survey::svymean, vartype = "se"))

## ----model--------------------------------------------------------------------
qsr_model(api00 ~ meals + ell, design = TRUE)
qsr_table(caption = "Table 1. Design-based regression (svyglm)")

## ----poverty------------------------------------------------------------------
svy <- qsr_survey
svy$line <- 1200 * 1.03^(svy$year - 2010)
d <- qsr_svydesign(svy, strata = "region", weights = "weight", register = FALSE)

# Headcount, gap and severity for the whole population
qsr_poverty(d, income = "ingreso_total", line = "line", digits = 4)

# Headcount by region
qsr_poverty(d, income = "ingreso_total", line = "line", alpha = 0,
            by = "region", digits = 4)

## ----inequality---------------------------------------------------------------
qsr_inequality(d, income = "ingreso_total", by = "indigenous",
               measures = c("gini", "theil_t", "theil_l"), digits = 4)

