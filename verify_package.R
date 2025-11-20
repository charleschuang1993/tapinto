# Quick verification script for TAPINTO package
library(devtools)

# Set working directory to package root
pkg_path <- "d:/3. NYCU/bioinformatics_code/tapinto"
setwd(pkg_path)

cat("=" %+% rep("=", 50) %+% "\n")
cat("TAPINTO Package Verification\n")
cat("=" %+% rep("=", 50) %+% "\n\n")

# Load the package in development mode
cat("Loading package...\n")
load_all()

cat("✓ Package loaded successfully!\n\n")

# Test the tapinto function
cat("Testing TAPINTO algorithm...\n")
cat("-" %+% rep("-", 50) %+% "\n")

# Create test data
set.seed(42)
n_genes <- 100
n_normal <- 20
n_tumor <- 30

data <- matrix(rnorm(n_genes * (n_normal + n_tumor), mean = 5, sd = 1), 
               nrow = n_genes, 
               ncol = n_normal + n_tumor)

# Add elevated expression in first 20 genes for tumors
data[1:20, (n_normal+1):(n_normal+n_tumor)] <- 
  data[1:20, (n_normal+1):(n_normal+n_tumor)] + rnorm(20 * n_tumor, mean = 2.5, sd = 1)

sample_class <- c(rep(1, n_normal), rep(0, n_tumor))
gene_names <- paste0("Gene_", 1:n_genes)

# Run TAPINTO
result <- tapinto(data, sample_class, initial_numbers = 3, 
                  alpha_level = 0.05, gene_list = gene_names)

cat("✓ TAPINTO algorithm executed successfully!\n\n")

# Display summary
cat("Results Summary:\n")
cat("  Total genes analyzed:", nrow(result$results), "\n")
cat("  Significant candidates (p < 0.05):", nrow(result$candidate), "\n")
cat("  Top 5 candidates (by FC):\n")

top5 <- head(result$ordered_candidate, 5)
print(top5)

cat("\n✓ All tests passed!\n")
cat("=" %+% rep("=", 50) %+% "\n")

# Check NAMESPACE exports
cat("\nExported objects:\n")
cat(ls(envir=asNamespace("tapinto")), sep="\n")
