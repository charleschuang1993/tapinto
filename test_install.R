# Test script for tapinto package installation from GitHub

cat("=== TAPINTO Package Test ===\n\n")

# Step 1: Check if devtools is installed
cat("Step 1: Checking devtools...\n")
if (!require("devtools", quietly = TRUE)) {
  cat("Installing devtools...\n")
  install.packages("devtools", repos="https://cran.r-project.org")
}
cat("✓ devtools loaded\n\n")

# Step 2: Install from GitHub
cat("Step 2: Installing tapinto from GitHub...\n")
tryCatch({
  devtools::install_github("charleschuang1993/tapinto")
  cat("✓ Installation successful!\n\n")
}, error = function(e) {
  cat("✗ Installation failed:\n")
  print(e)
})

# Step 3: Load the package
cat("Step 3: Loading tapinto package...\n")
tryCatch({
  library(tapinto)
  cat("✓ Package loaded successfully!\n\n")
}, error = function(e) {
  cat("✗ Failed to load package:\n")
  print(e)
})

# Step 4: List available functions
cat("Step 4: Available functions in tapinto:\n")
available_funcs <- ls("package:tapinto")
for (func in available_funcs) {
  cat("  -", func, "\n")
}
cat("\n")

# Step 5: Test the main function with sample data
cat("Step 5: Testing tapinto() function with sample data...\n")
tryCatch({
  # Create sample expression data
  set.seed(42)
  n_genes <- 100
  n_tumor_samples <- 20
  n_normal_samples <- 20
  
  # Simulate expression matrix
  # Tumor samples: some genes have high expression outliers
  tumor_expr <- matrix(rnorm(n_genes * n_tumor_samples, mean = 5, sd = 1.5), 
                       nrow = n_genes, ncol = n_tumor_samples)
  
  # Add outlier expression to some genes (rows 1-10)
  tumor_expr[1:10, 1:3] <- tumor_expr[1:10, 1:3] + 5
  
  # Normal samples: baseline expression
  normal_expr <- matrix(rnorm(n_genes * n_normal_samples, mean = 4, sd = 1), 
                        nrow = n_genes, ncol = n_normal_samples)
  
  # Combine data
  combined_data <- cbind(tumor_expr, normal_expr)
  
  # Create sample class vector (0 = tumor, 1 = normal)
  sample_class <- c(rep(0, n_tumor_samples), rep(1, n_normal_samples))
  
  # Create gene names
  gene_names <- paste0("Gene_", 1:n_genes)
  
  # Run tapinto
  cat("  - Running tapinto with 100 genes, 20 tumor samples, 20 normal samples\n")
  result <- tapinto(data = combined_data, 
                    sample_class = sample_class,
                    initial_numbers = 2,
                    alpha_level = 0.05,
                    gene_list = gene_names)
  
  cat("✓ Function executed successfully!\n\n")
  
  # Step 6: Display results
  cat("Step 6: Results Summary:\n")
  cat("  - Total genes tested:", nrow(result$results), "\n")
  cat("  - Significant candidates (p < 0.05):", nrow(result$candidate), "\n")
  
  if (nrow(result$ordered_candidate) > 0) {
    cat("\n  Top 5 candidates by fold-change:\n")
    top_n <- min(5, nrow(result$ordered_candidate))
    print(head(result$ordered_candidate, top_n))
  }
  
}, error = function(e) {
  cat("✗ Error during function test:\n")
  print(e)
})

cat("\n=== Test Completed ===\n")
