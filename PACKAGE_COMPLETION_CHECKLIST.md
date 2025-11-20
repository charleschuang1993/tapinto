# TAPINTO R Package 打包完成清單

## ✅ Package 結構已完成

### 核心文件
- ✓ `R/tapinto.R` - 核心 `tapinto()` 函式（從 TAPINTO_Summary.R 提取）
- ✓ `DESCRIPTION` - Package metadata (Email: charleschuang1993@gmail.com)
- ✓ `NAMESPACE` - 函式匯出設定
- ✓ `README.md` - 完整文件與使用指南
- ✓ `.Rproj` - RStudio project 配置

### 測試與文件
- ✓ `tests/testthat/test_tapinto.R` - 單元測試
- ✓ `man/` - Roxygen 文件目錄（已準備）
- ✓ `.gitignore` - Git 忽略規則
- ✓ `.Rbuildignore` - Build 忽略規則

### 輔助文件
- ✓ `GITHUB_SETUP.md` - GitHub 推送與安裝指南
- ✓ `verify_package.R` - Package 驗證腳本

---

## 📋 核心演算法詳解

### tapinto() 函式參數
```r
tapinto(
  data,              # 表達量矩陣 (基因 × 樣本)
  sample_class,      # 樣本分類向量 (1=正常, 0=腫瘤)
  initial_numbers=3, # 起始計算標準差的最少樣本數 (≥2)
  threshold_mode=0,  # 0=最大SD閾值, 1=替代函式
  alpha_level=0.05,  # 統計顯著性級別
  gene_list          # 基因名稱向量
)
```

### 演算法流程
1. **排序**: 對每個基因的腫瘤樣本按表達量從高到低排序
2. **累積SD**: 從前 initial_numbers 個樣本開始，逐步增加樣本數並計算 SD
3. **尋找最優點**: 找到 SD 最大的位置作為 cutoff point
4. **計算特徵**: 
   - 前 cutoff 個樣本的平均表達量
   - 與正常樣本平均值的 fold-change
   - outlier 樣本佔比
5. **統計檢驗**: Wilcoxon rank-sum test (p-value)
6. **篩選**: 保留 p-value < alpha_level 的基因

---

## 🚀 推送到 GitHub 的步驟

### 1. 初始化本地 Git
```powershell
cd "d:\3. NYCU\bioinformatics_code\tapinto"
git init
git config user.name "Charles Chuang"
git config user.email "charleschuang1993@gmail.com"
git add .
git commit -m "Initial commit: TAPINTO package with core algorithm"
```

### 2. 在 GitHub 建立 Repository
- 瀏覽 https://github.com/new
- Repository name: `tapinto`
- Public (讓他人可以下載)
- 不勾選 "Initialize this repository with a README"

### 3. 連接與推送
```powershell
# HTTPS 方式
git remote add origin https://github.com/charleschuang1993/tapinto.git

# 或 SSH 方式（需設定 SSH key）
# git remote add origin git@github.com:charleschuang1993/tapinto.git

# 驗證
git remote -v

# 推送
git branch -M main
git push -u origin main
```

---

## 📥 其他研究者的安裝方式

### 方式 1: 直接從 GitHub 安裝（推薦）
```r
install.packages("devtools")
devtools::install_github("charleschuang1993/tapinto")
```

### 方式 2: 本地安裝
```r
devtools::install_local("d:/path/to/tapinto")
```

---

## ✨ 後續增強建議（可選）

1. **建立 CRAN Release**
   - 符合 CRAN 規範（使用 `devtools::check()`）
   - 提交至 CRAN (https://cran.r-project.org/submit.html)

2. **建立文件網站**
   ```r
   install.packages("pkgdown")
   pkgdown::build_site()
   ```
   - 在 GitHub Settings → Pages 啟用
   - 自動生成漂亮的文件網站

3. **新增 CI/CD**
   - 添加 `.github/workflows/` 用於自動測試
   - GitHub Actions 自動在推送時執行 `devtools::check()`

4. **版本控制與 Release**
   - 在 GitHub 上建立 Release (e.g., v0.1.0)
   - 使用者可安裝特定版本: `devtools::install_github("charleschuang1993/tapinto@v0.1.0")`

---

## 📝 使用範例

```r
library(tapinto)

# 準備數據
data <- your_expression_matrix    # 基因 × 樣本
sample_class <- c(rep(1, n_normal), rep(0, n_tumor))  # 1=正常, 0=腫瘤
gene_list <- rownames(data)       # 或自定義基因名稱

# 執行 TAPINTO
result <- tapinto(
  data = data,
  sample_class = sample_class,
  initial_numbers = 3,      # 最少從前3高開始算SD
  alpha_level = 0.05,
  gene_list = gene_list
)

# 查看結果
head(result$ordered_candidate)    # 前6個候選基因（按FC排序）
result$candidate                  # 所有顯著基因
result$cut_off_value              # 每個基因的最優 cutoff
```

---

## 📄 論文發表建議

提及：
- "We implemented the TAPINTO algorithm, available as an R package on GitHub 
  (https://github.com/charleschuang1993/tapinto), enabling reproducible TAA 
  identification for future research."
  
補充材料可包含：
- Package installation instructions
- Complete algorithm flowchart
- Validation results
- Comparison with other methods

---

## ✅ 準備就緒！

所有檔案已組織完成，可以直接推送到 GitHub。
如有任何問題，詳見 `GITHUB_SETUP.md`。

**下一步**: 執行 `GITHUB_SETUP.md` 中的 PowerShell 指令初始化並推送。
