## ----setup, include = FALSE---------------------------------------------------
# CRAN policy: at most 2 threads (Polars reads this when rquasar loads)
Sys.setenv(POLARS_MAX_THREADS = 2)
options(rquasar.threads = 2L)
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>",
  eval = FALSE
)

## ----quickstart---------------------------------------------------------------
# library(rquasar)
# 
# qsr_config(random_seed = 42)
# qsr_data(mtcars)
# 
# # Fit a Random Forest
# qsr_ml(mpg ~ ., method = "rf")
# 
# # Cross-validate
# qsr_cv(mpg ~ ., method = "rf", k = 5)

## ----compare------------------------------------------------------------------
# library(rquasar)
# data(wage1, package = "wooldridge")
# 
# qsr_config(random_seed = 42)
# qsr_data(wage1)
# 
# # Fit statistical model
# qsr_model(lwage ~ educ + exper + tenure, name = "ols")
# 
# # Fit ML models
# qsr_ml(lwage ~ educ + exper + tenure, method = "rf", name = "forest")
# qsr_ml(lwage ~ educ + exper + tenure, method = "nn", size = 10, name = "nnet")
# 
# # Compare all models
# qsr_compare()

## ----cv-----------------------------------------------------------------------
# qsr_data(mtcars)
# 
# # Compare methods via CV
# qsr_cv(mpg ~ wt + hp + disp, method = "rf", k = 10)
# qsr_cv(mpg ~ wt + hp + disp, method = "tree", k = 10)
# qsr_cv(mpg ~ wt + hp + disp, method = "nn", k = 10, size = 5)

## ----unsupervised-------------------------------------------------------------
# qsr_data(iris[, 1:4])
# 
# # K-Means clustering
# qsr_ml(method = "kmeans", centers = 3)
# 
# # PCA
# qsr_ml(method = "pca")

## ----args---------------------------------------------------------------------
# # Random Forest with 1000 trees
# qsr_ml(mpg ~ ., method = "rf", num.trees = 1000)
# 
# # XGBoost with custom parameters
# qsr_ml(mpg ~ ., method = "xgboost", nrounds = 200, max_depth = 6)
# 
# # Neural Network with 20 hidden units
# qsr_ml(mpg ~ ., method = "nn", size = 20, maxit = 500)
# 
# # Lasso with specific lambda range
# qsr_ml(mpg ~ ., method = "lasso")

## ----output-------------------------------------------------------------------
# qsr_data(mtcars)
# qsr_ml(mpg ~ ., method = "rf")
# 
# # Variable importance plot
# qsr_plot(type = "importance")

