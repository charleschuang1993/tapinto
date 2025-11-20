# TAPINTO R Package - GitHub Setup Guide

## Step 1: Initialize Git Repository

Execute in PowerShell (in the `d:\3. NYCU\bioinformatics_code\tapinto` folder):

```powershell
cd "d:\3. NYCU\bioinformatics_code\tapinto"

# Initialize git
git init

# Configure git (optional, if not already set globally)
git config user.name "Charles Chuang"
git config user.email "charleschuang1993@gmail.com"

# Add all files
git add .

# Commit initial version
git commit -m "Initial commit: TAPINTO package with core algorithm"
```

## Step 2: Create Repository on GitHub

1. Log in to https://github.com
2. Click "+" in the top right corner → "New repository"
3. Configure as follows:
   - **Repository name**: `tapinto`
   - **Description**: TAPINTO: Tumor Associated Antigen Selection Platform
   - **Public** (so other scientists can download it)
   - **Initialize with README**: Uncheck (already have README.md)
   - Click "Create repository"

## Step 3: Connect Local and Remote Repository

Execute in PowerShell:

```powershell
cd "d:\3. NYCU\bioinformatics_code\tapinto"

# Add remote (use HTTPS or SSH)
# For HTTPS (recommended for first-time use):
git remote add origin https://github.com/charleschuang1993/tapinto.git

# Or use SSH (requires SSH key setup):
# git remote add origin git@github.com:charleschuang1993/tapinto.git

# Verify remote configuration
git remote -v

# Push to GitHub
git branch -M main
git push -u origin main
```

## Step 4: Verify Upload

Check GitHub:
- Browse https://github.com/charleschuang1993/tapinto
- You should see R/TAPINTO.R, DESCRIPTION, README.md, and other files

## Step 5: Installation and Usage

Other scientists can install the package using:

```r
# Install devtools (if not already installed)
install.packages("devtools")

# Install TAPINTO from GitHub
devtools::install_github("charleschuang1993/tapinto")

# Load and use
library(tapinto)

result <- tapinto(your_data, sample_class, initial_numbers=3, 
                  alpha_level=0.05, gene_list=your_genes)
```

## Step 6: Future Updates

When updating the package:

```powershell
cd "d:\3. NYCU\bioinformatics_code\tapinto"

# After modifying code...

git add .
git commit -m "Description of changes"
git push origin main
```

## Frequently Asked Questions

### How to authenticate with GitHub?

For HTTPS, you will be prompted for:
- **Username**: charleschuang1993
- **Password**: Use Personal Access Token (not your password)
  - Create one in GitHub Settings → Developer settings → Personal access tokens

For SSH, you need to set up an SSH key (advanced)

### How to create a Release?

Create an official version on GitHub:
1. Click "Releases" tab
2. Click "Create a new release"
3. Enter version number (e.g., v0.1.0)
4. Add Release Notes

Users can install a specific version using:
```r
devtools::install_github("charleschuang1993/tapinto@v0.1.0")
```

### How to create documentation website?

You can use `pkgdown` to automatically generate documentation:

```r
install.packages("pkgdown")
setwd("d:/3. NYCU/bioinformatics_code/tapinto")
pkgdown::build_site()
```

Then enable GitHub Pages in GitHub Settings → Pages (docs folder)

---

Done! Your TAPINTO package is ready for other scientists to use.
