## ********************
## 创建 R 包
## ********************

## 关于本脚本中每个步骤的详细说明，请参阅
## https://lcolladotor.github.io/biocthis/articles/zh_CN/biocthis_dev_scripts_zh_CN.html#create-pkg

## 首先，从 https://cran.r-project.org/ 安装 R，
## 并从 https://posit.co/download/rstudio-desktop/ 安装 RStudio Desktop。
## 两者都可以免费安装。

## 接下来，请打开 RStudio，因为下面要运行的代码是交互式的，
## 在 RStudio 中运行效果最好。

## 接下来，你可能需要安装几个 R 包。可以使用下面的代码安装，
## 它只会安装你还没有安装的包：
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
## BiocManager 可以安装来自 CRAN 和 Bioconductor 的包。要检查你已经安装的包
## 是否为最新版本，请使用：
BiocManager::valid()
## 如果你想从 GitHub 安装 biocthis 的开发版本
# BiocManager::install("lcolladotor/biocthis")

## 下面简要说明这些包的用途：
## * available：检查你的包名
## * BiocCheck：检查你的包是否符合 Bioconductor 的规范
## * BiocManager：安装 Bioconductor 包
## * BiocStyle：设置 vignette 的样式并链接到其他包
## * devtools：开发 R 包
## * knitr：生成 vignette
## * pkgdown：创建美观的文档网站
## * RefManageR：在包的 vignette 中引用其他包
## * rmarkdown：生成 README.md 并处理 vignette
## * rstudioapi：在 RStudio 中切换文件
## * sessioninfo：提供详细的 R 会话信息，对你和你的用户都很有用
## * usethis：创建模板，帮助你快速开始 R 包的开发工作


## 包名需要遵守一些规则。你还可以使用：
available::available("{{Package}}")
## 来检查你的包名是否已被占用，以及它是否有你可能不知道的含义。

usethis::create_package("{{Package}}")
## 这会在 RStudio 中打开一个新窗口

## 注意：如果你经常创建包，请查看 usethis::use_description() 的帮助文档，
## 了解如何在 R 中设置默认的作者信息。

## 添加 biocthis 的包开发文件。这些脚本还有其他语言的版本，例如英文 (en)，
## 可以使用下面的代码。所有可用的语言请查看 ?biocthis::use_bioc_pkg_templates。
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## 进入下一步：为你的包设置 Git 和 GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## 本模板由 https://lcolladotor.github.io/biocthis/ 生成
