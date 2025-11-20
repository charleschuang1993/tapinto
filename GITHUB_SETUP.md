# TAPINTO R Package - GitHub Setup Guide

## 步驟 1: 初始化 Git Repository

在 PowerShell 中執行（在 `d:\3. NYCU\bioinformatics_code\tapinto` 資料夾中）：

```powershell
cd "d:\3. NYCU\bioinformatics_code\tapinto"

# 初始化 git
git init

# 配置 git（可選，如果尚未全域設定）
git config user.name "Charles Chuang"
git config user.email "charleschuang1993@gmail.com"

# 加入所有檔案
git add .

# 提交初始版本
git commit -m "Initial commit: TAPINTO package with core algorithm"
```

## 步驟 2: 在 GitHub 上建立 Repository

1. 登入 https://github.com
2. 點選右上角 "+" → "New repository"
3. 設定如下：
   - **Repository name**: `tapinto`
   - **Description**: TAPINTO: Tumor Associated Antigen Selection Platform
   - **Public** (讓其他科學家可以下載)
   - **Initialize with README**: 不勾選 (已有 README.md)
   - 點選 "Create repository"

## 步驟 3: 連接本地與遠端 Repository

在 PowerShell 中執行：

```powershell
cd "d:\3. NYCU\bioinformatics_code\tapinto"

# 新增遠端 (使用 HTTPS 或 SSH)
# 若使用 HTTPS (建議初次使用):
git remote add origin https://github.com/charleschuang1993/tapinto.git

# 或使用 SSH (需要設定 SSH key):
# git remote add origin git@github.com:charleschuang1993/tapinto.git

# 驗證遠端設定
git remote -v

# 推送到 GitHub
git branch -M main
git push -u origin main
```

## 步驟 4: 驗證上傳

檢查 GitHub：
- 瀏覽 https://github.com/charleschuang1993/tapinto
- 應該能看到 R/tapinto.R, DESCRIPTION, README.md 等檔案

## 步驟 5: 安裝與使用

其他科學家可以透過以下方式安裝：

```r
# 安裝 devtools (如果尚未安裝)
install.packages("devtools")

# 從 GitHub 安裝 TAPINTO
devtools::install_github("charleschuang1993/tapinto")

# 載入與使用
library(tapinto)

result <- tapinto(your_data, sample_class, initial_numbers=3, 
                  alpha_level=0.05, gene_list=your_genes)
```

## 步驟 6: 未來更新

當要更新 package 時：

```powershell
cd "d:\3. NYCU\bioinformatics_code\tapinto"

# 修改程式碼後...

git add .
git commit -m "Description of changes"
git push origin main
```

## 常見問題

### 如何認證 GitHub?

若使用 HTTPS，首次推送時會要求輸入：
- **Username**: charleschuang1993
- **Password**: 使用 Personal Access Token (而非密碼)
  - 在 GitHub 設定 → Developer settings → Personal access tokens 建立

若使用 SSH，需要先設定 SSH key (進階)

### 如何建立 Release?

在 GitHub 上建立正式版本：
1. 點選 "Releases" 分頁
2. 點選 "Create a new release"
3. 填入版本號 (e.g., v0.1.0)
4. 加入 Release Notes

使用者可用以下方式安裝特定版本：
```r
devtools::install_github("charleschuang1993/tapinto@v0.1.0")
```

### 如何建立文件網站?

可使用 `pkgdown` 自動生成文件網站：

```r
install.packages("pkgdown")
setwd("d:/3. NYCU/bioinformatics_code/tapinto")
pkgdown::build_site()
```

然後在 GitHub Settings → Pages 啟用 GitHub Pages (docs folder)

---

完成！你的 TAPINTO package 已準備好供其他科學家使用。
