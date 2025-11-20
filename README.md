"# TAPINTO: Tumor Associated Antigen Selection Platform

An R package implementing the TAPINTO algorithm for identifying tumor-associated antigens (TAAs) based on cumulative standard deviation analysis of RNA-seq expression data.

## Overview

TAPINTO is a computational method designed to identify potential tumor-associated antigens by analyzing RNA-seq expression patterns. The algorithm identifies genes with high expression in a subset of tumor samples relative to normal samples, making it suitable for cancer immunotherapy research and personalized medicine applications.

### Core Algorithm

For each gene, TAPINTO:
1. Sorts tumor samples by expression value (decreasing order)
2. Computes cumulative standard deviation starting from the top 2-3 samples
3. Identifies the optimal cutoff point as the position with maximum standard deviation
4. Calculates mean expression of selected "outlier" tumor samples
5. Computes fold-change relative to normal samples
6. Tests statistical significance using the Wilcoxon rank-sum test

## Installation

### From GitHub

```r
# Install devtools if needed
install.packages("devtools")

# Install TAPINTO from GitHub
devtools::install_github("charleschuang1993/tapinto")
```

### Local Installation

```r
# Clone the repository and install locally
devtools::install_local("path/to/tapinto")
```

## Quick Start

```r
library(tapinto)

# Prepare your data
# data: matrix with genes as rows, samples as columns
# sample_class: vector of 0 (tumor) and 1 (normal)
# gene_list: character vector of gene names

result <- tapinto(
  data = your_expression_matrix,
  sample_class = c(rep(1, n_normal), rep(0, n_tumor)),
  initial_numbers = 3,              # Start with top 3 samples
  threshold_mode = 0,               # Use maximum SD threshold
  alpha_level = 0.05,               # Significance cutoff
  gene_list = your_gene_names
)

# View results
head(result$ordered_candidate)      # Top candidates ordered by fold-change
head(result$candidate)              # All significant candidates
```

## Output

The `tapinto()` function returns a list with:

- **results**: Full results matrix with columns:
  - `mean_of_outliers`: Mean expression of selected tumor samples
  - `FC`: Fold-change relative to normal samples
  - `freq`: Percentage of tumor samples in the outlier group
  - `p_value`: Wilcoxon test p-value

- **candidate**: Significant candidates (p-value < alpha_level)

- **ordered_candidate**: Candidates ordered by fold-change (decreasing)

- **cut_off_value**: Cutoff indices for each gene

## Parameters

- `data`: Numeric matrix (genes × samples) of expression values
- `sample_class`: Binary vector indicating sample type (1=normal, 0=tumor)
- `initial_numbers`: Minimum number of top samples to start SD calculation (default: 3, must be ≥2)
- `threshold_mode`: 0 for maximum SD threshold (default), 1 for alternative function
- `alpha_level`: Significance threshold for p-values (default: 0.05)
- `gene_list`: Character vector of gene names/identifiers

## Example Workflow

```r
library(tapinto)

# Simulate expression data
set.seed(42)
n_genes <- 500
n_normal <- 30
n_tumor <- 50

data <- matrix(rnorm(n_genes * (n_normal + n_tumor), mean = 5, sd = 1), 
               nrow = n_genes, 
               ncol = n_normal + n_tumor)

# Add some genes with elevated expression in tumors
data[1:20, (n_normal+1):(n_normal+n_tumor)] <- 
  data[1:20, (n_normal+1):(n_normal+n_tumor)] + rnorm(20 * n_tumor, mean = 3, sd = 1)

sample_class <- c(rep(1, n_normal), rep(0, n_tumor))
gene_names <- paste0("Gene_", 1:n_genes)

# Run TAPINTO
result <- tapinto(data, sample_class, initial_numbers = 3, 
                  alpha_level = 0.05, gene_list = gene_names)

# Examine results
dim(result$candidate)                 # Number of significant TAA candidates
head(result$ordered_candidate, 10)    # Top 10 TAAs
```

## Citation

If you use TAPINTO in your research, please cite:

> [Publication details to be added]

## Author

Charles Chuang (charleschuang1993@gmail.com)

National Yang Ming Chiao Tung University

## License

GPL-3

## Contact

For questions, issues, or contributions, please open an issue on GitHub or contact the author directly." 
