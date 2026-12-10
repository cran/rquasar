## ----setup, include = FALSE---------------------------------------------------
# CRAN policy: at most 2 threads (Polars reads this when rquasar loads)
Sys.setenv(POLARS_MAX_THREADS = 2)
options(rquasar.threads = 2L)
options(cli.unicode = FALSE, useFancyQuotes = FALSE)
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>",
  eval = requireNamespace("nycflights13", quietly = TRUE)
)

## ----write--------------------------------------------------------------------
library(rquasar)

csv <- file.path(tempdir(), "flights.csv")
write.csv(nycflights13::flights, csv, row.names = FALSE)

## ----group--------------------------------------------------------------------
qsr_fast_group(csv, by = "carrier", col = "dep_delay", fn = "mean")

## ----filter-------------------------------------------------------------------
long_haul <- qsr_fast_filter(csv, col = "distance", op = "gt", value = 2500)
nrow(long_haul)

## ----read---------------------------------------------------------------------
qsr_read(csv, columns = c("carrier", "dep_delay", "distance"), n_rows = 5)

## ----heterogeneous, eval = FALSE----------------------------------------------
# # Pipe-separated, latin1-encoded, 71 columns -> read only the 6 you need
# qsr_read(
#   "padron.csv",
#   delim = "|", encoding = "latin1",
#   columns = c("TELEFONO", "PROVINCIA_NOR", "SEGMENTO_TELCO"),
#   n_rows = 5000
# )

## ----sink, eval = FALSE-------------------------------------------------------
# # Tens of GB -> a projected, UTF-8, columnar staging file, in flat memory
# qsr_sink_parquet(
#   "padron.csv", "bronze/padron.parquet",
#   delim = "|", encoding = "latin1",
#   columns = c("TELEFONO", "PROVINCIA_NOR", "SEGMENTO_TELCO", "TIPO_ACCESO")
# )
# 
# qsr_read("bronze/padron.parquet")   # fast columnar read from here on

