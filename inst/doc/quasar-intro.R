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
  eval = TRUE,
  fig.width = 7,
  fig.height = 5
)

## ----quickstart---------------------------------------------------------------
library(rquasar)

# 1. Configure once
qsr_config()

# 2. Register data
qsr_data(mtcars)

# 3. Fit a model (one line -- data comes from context)
qsr_model(mpg ~ wt + hp + disp)

# 4. Publication-ready table (zero arguments -- reads model from context)
qsr_table()

# 5. Coefficient plot (zero arguments -- reads model from context)
qsr_plot(type = "coefficient")

## ----scaffold, eval = FALSE---------------------------------------------------
# qsr_init(
#   name   = "electoral_analysis_2024",
#   type   = "academic",
#   author = "Jane Doe"
# )

## ----context------------------------------------------------------------------
# Configure analysis parameters
qsr_config(
  significance_level = 0.05,
  random_seed        = 42,
  output_format      = "apa7"
)

# Register data -- all functions now know about it
qsr_data(mtcars)

# Fit models -- stored in context by name
qsr_model(mpg ~ wt + hp, name = "base")
qsr_model(mpg ~ wt + hp + disp + qsec, name = "full")

# Everything downstream works with zero arguments
qsr_table()                       # table from last model
qsr_table(type = "summary")      # descriptive stats from active data
qsr_plot(type = "coefficient")    # coefficient plot from last model
qsr_plot(type = "correlation")    # correlation matrix from active data

## ----db, eval = FALSE---------------------------------------------------------
# # SQLite -- zero setup
# qsr_db("sqlite", dbname = "research.sqlite", table = "surveys")
# 
# # PostgreSQL -- credentials from environment variables
# qsr_db("postgres", dbname = "research",
#        query = "SELECT * FROM surveys WHERE year > 2020")

## ----fetch, eval = FALSE------------------------------------------------------
# # World Bank GDP per capita
# qsr_fetch("worldbank", indicator = "NY.GDP.PCAP.CD",
#           country = "all", start = 2000, end = 2023)
# 
# # FRED unemployment rate
# qsr_fetch("fred", series_id = "UNRATE")
# 
# # Any CSV from a URL
# qsr_fetch("url", url = "https://example.com/data.csv")

## ----python, eval = FALSE-----------------------------------------------------
# # Call any Python function
# qsr_python("math", fn = "sqrt", args = list(16))
# 
# # Fit a scikit-learn model
# qsr_python("sklearn.linear_model", fn = "LinearRegression",
#            fit = list(X_train, y_train), predict = X_test)

## ----tables_demo--------------------------------------------------------------
library(rquasar)

model <- lm(mpg ~ wt + hp, data = mtcars)
qsr_table(model, caption = "Table 1. OLS Estimates of Fuel Efficiency")

## ----tables_export, eval = FALSE----------------------------------------------
# qsr_table(model, export = c("html", "latex", "word"))

## ----plot_scatter-------------------------------------------------------------
qsr_plot(mtcars, type = "scatter", x = wt, y = mpg, color = cyl,
         title = "Weight vs. Fuel Efficiency")

## ----plot_coef----------------------------------------------------------------
model <- lm(mpg ~ wt + hp + disp + qsec, data = mtcars)
qsr_plot(model, type = "coefficient",
         title = "Figure 1. OLS Coefficient Estimates")

## ----interactive, eval = FALSE------------------------------------------------
# qsr_plot(mtcars, type = "scatter", x = wt, y = mpg,
#          interactive = TRUE)

## ----plotly_native, eval = FALSE----------------------------------------------
# # 3D scatter
# qsr_plot(mtcars, type = "scatter3d", x = wt, y = hp, z = mpg, color = cyl)
# 
# # Correlation heatmap (interactive)
# qsr_plot(mtcars, type = "heatmap")
# 
# # Radar chart
# qsr_plot(team_stats, type = "radar", color = team)

## ----themes, eval = FALSE-----------------------------------------------------
# qsr_plot(mtcars, type = "scatter", x = wt, y = mpg,
#          theme = "quasar_academic")   # serif, clean, publication-ready
# qsr_plot(mtcars, type = "scatter", x = wt, y = mpg,
#          theme = "quasar_minimal")    # no grid, axis lines only
# qsr_plot(mtcars, type = "scatter", x = wt, y = mpg,
#          theme = "quasar_dark")       # dark background for presentations

## ----pipeline, eval = FALSE---------------------------------------------------
# library(rquasar)
# 
# qsr_config(output_format = "apa7")
# qsr_db("sqlite", dbname = "study_data.sqlite", table = "responses")
# qsr_model(satisfaction ~ age + income + education)
# qsr_table(caption = "Table 1. OLS Estimates")
# qsr_table(type = "summary", caption = "Table 2. Descriptive Statistics")
# qsr_plot(type = "coefficient", title = "Figure 1. Effect Sizes")
# qsr_plot(type = "correlation", title = "Figure 2. Correlation Matrix",
#          interactive = TRUE, export = "html")
# qsr_report(title = "Customer Satisfaction Analysis", journal = "r_journal")

## ----rust_read, eval = FALSE--------------------------------------------------
# # Read a 50M-row CSV -- 10-30x faster than read.csv()
# qsr_read("data/large_file.csv")
# 
# # Fast summary stats without loading the full file into R
# qsr_fast_summary("data/large_file.csv")
# 
# # Group-by aggregation directly on the file
# qsr_fast_group("data/sales.csv", by = "region", col = "revenue", fn = "mean")
# 
# # Filter 100M rows in milliseconds
# qsr_fast_filter("data/logs.csv", col = "status", op = "eq", value = 200)

## ----benchmark, eval = FALSE--------------------------------------------------
# # Compare QUASAR vs base R on your own data
# qsr_benchmark("data/big_file.csv")
# 
# # Reports wall-clock and peak memory. See the benchmarks repo for the honest
# # comparison against data.table and dplyr.

