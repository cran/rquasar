## ----setup, include = FALSE---------------------------------------------------
# CRAN policy: at most 2 threads (Polars reads this when rquasar loads)
Sys.setenv(POLARS_MAX_THREADS = 2)
options(rquasar.threads = 2L)
knitr::opts_chunk$set(collapse = TRUE, comment = "#>", eval = FALSE)

## ----install------------------------------------------------------------------
# # development version
# # install.packages("pak")
# pak::pak("TodoEconometria/R-QUASAR/quasar")
# 
# # once on CRAN
# install.packages("rquasar")

## ----verify-------------------------------------------------------------------
# library(rquasar)
# 
# # context engine
# qsr_config()
# qsr_data(mtcars)
# qsr_model(mpg ~ wt + hp)
# qsr_table()
# 
# # Rust backend (operates on a file)
# tmp <- tempfile(fileext = ".csv")
# write.csv(mtcars, tmp, row.names = FALSE)
# qsr_fast_group(tmp, by = "cyl", col = "mpg", fn = "mean")

## ----anthropic----------------------------------------------------------------
# Sys.setenv(ANTHROPIC_API_KEY = "sk-ant-...")
# 
# qsr_ai_classify(
#   data       = survey_data,
#   column     = "crop_name",
#   categories = c("coca", "coffee", "cacao", "banana", "other")
# )

## ----ollama-------------------------------------------------------------------
# qsr_ai_classify(
#   data       = survey_data,
#   column     = "crop_name",
#   categories = c("coca", "coffee", "cacao", "banana", "other"),
#   provider   = "ollama"
# )
# 
# # pick the model and host if you like:
# Sys.setenv(QSR_OLLAMA_MODEL = "llama3.1",
#            OLLAMA_HOST = "http://localhost:11434")

