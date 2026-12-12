## ********************
## 建立 R 套件
## ********************

## 關於本腳本中每個步驟的詳細說明，請參閱
## https://lcolladotor.github.io/biocthis/articles/zh_TW/biocthis_dev_scripts_zh_TW.html#create-pkg

## 首先，從 https://cran.r-project.org/ 安裝 R，
## 並從 https://posit.co/download/rstudio-desktop/ 安裝 RStudio Desktop。
## 兩者都可以免費安裝。

## 接下來，請開啟 RStudio，因為接下來要執行的程式碼是互動式的，
## 在 RStudio 中執行效果最好。

## 接下來，你可能需要安裝幾個 R 套件。可以使用下面的程式碼安裝，
## 它只會安裝你還沒有安裝的套件：
if (!requireNamespace("BiocManager", quietly = TRUE)) {
    install.packages("BiocManager")
}
dev_pkgs <- c(
    "available",
    "BiocCheck",
    "BiocStyle",
    "biocthis",
    "devtools",
    "knitr",
    "pkgdown",
    "RefManageR",
    "rmarkdown",
    "rstudioapi",
    "sessioninfo",
    "styler",
    "usethis"
)
dev_pkgs <- dev_pkgs[!dev_pkgs %in% rownames(installed.packages())]
if (length(dev_pkgs) > 0) {
    BiocManager::install(dev_pkgs)
}
## BiocManager 可以安裝來自 CRAN 和 Bioconductor 的套件。若要檢查你已經安裝的
## 套件是否為最新版本，請使用：
BiocManager::valid()
## 如果你想從 GitHub 安裝 biocthis 的開發版本
# BiocManager::install("lcolladotor/biocthis")

## 以下簡要說明這些套件的用途：
## * available：檢查你的套件名稱
## * BiocCheck：檢查你的套件是否符合 Bioconductor 的規範
## * BiocManager：安裝 Bioconductor 套件
## * BiocStyle：設定 vignette 的樣式並連結到其他套件
## * devtools：開發 R 套件
## * knitr：產生 vignette
## * pkgdown：建立美觀的說明文件網站
## * RefManageR：在套件的 vignette 中引用其他套件
## * rmarkdown：產生 README.md 並處理 vignette
## * rstudioapi：在 RStudio 中切換檔案
## * sessioninfo：提供詳細的 R 工作階段資訊，對你和你的使用者都很有用
## * usethis：建立範本，幫助你快速開始 R 套件的開發工作


## 套件名稱需要遵守一些規則。你也可以使用：
available::available("{{Package}}")
## 來檢查你的套件名稱是否已被使用，以及它是否帶有你可能不知道的含義。

usethis::create_package("{{Package}}")
## 這會在 RStudio 中開啟一個新視窗

## 注意：如果你經常建立套件，請查看 usethis::use_description() 的說明文件，
## 了解如何在 R 中設定預設的作者資訊。

## 加入 biocthis 的套件開發檔案。這些腳本也有其他語言的版本，例如英文 (en)，
## 可以使用下面的程式碼取得。所有可用的語言請查看 ?biocthis::use_bioc_pkg_templates。
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## 進入下一步：為你的套件設定 Git 和 GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## 本範本是使用 https://lcolladotor.github.io/biocthis/ 產生的
