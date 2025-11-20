library(testthat)

test_that("tapinto function works with basic input", {
  
  # Create simple test data
  set.seed(123)
  data <- matrix(c(
    1, 2, 3, 4, 5, 1, 1.5, 2, 2.5, 3,
    2, 3, 4, 5, 6, 1, 1.5, 2, 2.5, 3
  ), nrow = 2, ncol = 10)
  
  sample_class <- c(rep(1, 5), rep(0, 5))
  gene_names <- c("Gene1", "Gene2")
  
  # Run tapinto
  result <- tapinto(data, sample_class, initial_numbers = 2, 
                   alpha_level = 0.1, gene_list = gene_names)
  
  # Check output structure
  expect_is(result, "list")
  expect_true("results" %in% names(result))
  expect_true("candidate" %in% names(result))
  expect_true("ordered_candidate" %in% names(result))
  expect_true("cut_off_value" %in% names(result))
  
  # Check dimensions
  expect_equal(nrow(result$results), 2)
  expect_equal(ncol(result$results), 4)
  
  # Check column names
  expected_cols <- c("mean_of_outliers", "FC", "freq", "p_value")
  expect_equal(colnames(result$results), expected_cols)
  
  # Check rownames
  expect_equal(rownames(result$results), gene_names)
})


test_that("tapinto handles edge cases", {
  
  # Test with single gene
  data <- matrix(c(1, 2, 3, 4, 5, 1, 1, 1, 1, 1), nrow = 1, ncol = 10)
  sample_class <- c(rep(1, 5), rep(0, 5))
  gene_names <- "Gene1"
  
  result <- tapinto(data, sample_class, initial_numbers = 2, gene_list = gene_names)
  
  expect_equal(nrow(result$results), 1)
  expect_is(result$cut_off_value, "numeric")
})


test_that("tapinto outputs are numeric", {
  
  set.seed(456)
  data <- matrix(rnorm(20 * 30, mean = 5, sd = 1), nrow = 20, ncol = 30)
  sample_class <- c(rep(1, 15), rep(0, 15))
  gene_names <- paste0("Gene_", 1:20)
  
  result <- tapinto(data, sample_class, initial_numbers = 3, gene_list = gene_names)
  
  # Check that results are numeric
  expect_true(is.numeric(result$results[, "mean_of_outliers"]))
  expect_true(is.numeric(result$results[, "FC"]))
  expect_true(is.numeric(result$results[, "freq"]))
  expect_true(is.numeric(result$results[, "p_value"]))
})
