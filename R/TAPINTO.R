#' TAPINTO: Tumor Associated Antigen Selection Platform
#'
#' Identifies tumor-associated antigens based on cumulative standard deviation analysis
#' of RNA-seq expression data.
#'
#' @param data A numeric matrix where rows are genes and columns are samples.
#' @param sample_class A binary vector indicating sample class: 1 for normal, 0 for tumor.
#' @param initial_numbers Minimum number of samples to start SD calculation (default: 3).
#' @param threshold_mode 0 for maximum SD threshold (default), 1 for alternative threshold function.
#' @param alpha_level Significance level for p-value filtering (default: 0.05).
#' @param gene_list A character vector of gene names (rownames of data).
#'
#' @return A list containing:
#'   \item{results}{Full results matrix with columns: mean_of_outliers, FC, freq, p_value}
#'   \item{candidate}{Significant candidates filtered by alpha_level}
#'   \item{ordered_candidate}{Candidates ordered by fold-change (decreasing)}
#'   \item{cut_off_value}{Cutoff indices for each gene}
#'
#' @details
#' The TAPINTO algorithm:
#' 1. Sorts tumor samples by expression value (decreasing)
#' 2. Computes cumulative SD from top N samples (starting from initial_numbers)
#' 3. Identifies cutoff point as the position with maximum SD
#' 4. Calculates mean expression of outlier samples and fold-change vs. normal
#' 5. Tests significance using Wilcoxon rank-sum test
#'
#' @examples
#' \dontrun{
#'   # Example with sample data
#'   data <- matrix(rnorm(100*50, mean=5, sd=2), nrow=100, ncol=50)
#'   sample_class <- c(rep(1, 25), rep(0, 25))
#'   gene_names <- paste0("Gene_", 1:100)
#'
#'   result <- tapinto(data, sample_class, initial_numbers=3,
#'                    alpha_level=0.05, gene_list=gene_names)
#'
#'   # View top candidates
#'   head(result$ordered_candidate)
#' }
#'
#' @export
tapinto <- function(data, sample_class, initial_numbers=3, threshold_mode=0, 
                    alpha_level=0.05, gene_list) {
  
  # Extract tumor and normal samples
  tumor_sample <- data[, sample_class == 0]
  normal_sample <- data[, sample_class == 1]
  
  # Sort tumor samples in decreasing order
  tumor_sample_sort <- apply(tumor_sample[, 1:ncol(tumor_sample)], 1, 
                             function(x) sort(x, decreasing = TRUE))
  
  # Calculate cumulative SD for each gene
  # Starting from initial_numbers to the total number of tumor samples
  sd_dis <- apply(tumor_sample_sort, 2, 
                  function(x1) sapply(c(initial_numbers:length(x1)), 
                                      function(x2) sd(x1[1:x2])))
  
  # Determine cutoff values
  if (threshold_mode == 0) {
    # Mode 0: Maximum SD position
    cut_off_value <- apply(sd_dis, 2, function(x) as.numeric(which.max(x)))
  } else {
    # Mode 1: Alternative threshold function
    cut_off_value <- apply(sd_dis, 2, function(x) cut_off_value_function(x))
  }
  
  # Calculate mean expression of outliers
  mean_of_outliers <- sapply(1:nrow(tumor_sample), 
                             function(x) mean(as.numeric(tumor_sample_sort[1:cut_off_value[[x]], x])))
  
  # Calculate frequencies as percentage
  freq <- cut_off_value / ncol(tumor_sample) * 100
  
  # Calculate mean expression in normal samples
  nmean <- sapply(1:nrow(normal_sample), 
                  function(x) mean(as.numeric(normal_sample[x,])))
  
  # Calculate fold-change
  FC <- mean_of_outliers / nmean
  
  # Wilcoxon rank-sum test for statistical significance
  p_value <- sapply(1:nrow(data), 
                    function(x) wilcox.test(as.numeric(tumor_sample_sort[1:cut_off_value[x], x]), 
                                            as.numeric(normal_sample[x,]), 
                                            alternative = "greater", 
                                            exact = FALSE, 
                                            correct = FALSE)$p.value)
  
  # Compile results
  SD_results <- cbind(mean_of_outliers, FC, freq, p_value)
  rownames(SD_results) <- gene_list
  
  # Filter by significance level
  significant_diff <- SD_results[, "p_value"] < alpha_level
  SD_results_candidates <- na.omit(SD_results[significant_diff, ])
  
  # Order candidates by fold-change (decreasing)
  SD_results_order <- SD_results_candidates[order(SD_results_candidates[, "FC"], decreasing = TRUE), ]
  
  # Return results as list
  list(results = SD_results, 
       candidate = SD_results_candidates, 
       ordered_candidate = SD_results_order, 
       cut_off_value = cut_off_value)
}


#' Alternative threshold determination function
#'
#' Helper function for determining cutoff values using alternative threshold mode.
#'
#' @param x A numeric vector of cumulative standard deviations.
#'
#' @return An integer index indicating the cutoff position.
#' 
#' @keywords internal
cut_off_value_function <- function(x) {
  # Find the last position where SD is increasing
  cut_off_value <- NULL
  for (i in length(x):2) {
    if (x[i] > x[i - 1]) {
      cut_off_value <- rbind(cut_off_value, i)
      break
    }
  }
  if (length(cut_off_value) == 0) {
    cut_off_value <- 2
  }
  return(as.numeric(cut_off_value))
}
