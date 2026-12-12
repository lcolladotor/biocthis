## 错过了上一步吗？就是设置 R 包核心文件的那一步。
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## ********************************
## 在 commit 之前更新你的包的代码
## ********************************

## 关于本脚本中每个步骤的详细说明，请参阅
## https://lcolladotor.github.io/biocthis/articles/zh_CN/biocthis_dev_scripts_zh_CN.html#update

## 自动将你的包中的代码重新格式化为适用于 Bioconductor 的风格
## 注意，你可以把这个函数与 RStudio 魔术棒下拉菜单中的 "Reformat code"
## 按钮配合使用。快捷键是
## macOS：shift + command + A
## Windows：shift + control + A
styler::style_pkg(transformers = biocthis::bioc_style())
styler::style_dir(usethis::proj_path("dev"), transformers = biocthis::bioc_style())
styler::style_dir(
    usethis::proj_path("vignettes"),
    transformers = biocthis::bioc_style(),
    filetype = "Rmd"
)
styler::style_file(usethis::proj_path("README.Rmd"), transformers = biocthis::bioc_style())

## 重新生成文档文件
devtools::document()

## 你可能还需要重新渲染 README.Rmd 文件来更新 README.md。
devtools::build_readme()

## 在 Bioconductor 发布新版本之后（通常在四月和十月），
## 请在下面的网址查看你可能需要更新的内容（通常什么都不需要）：
## https://lcolladotor.github.io/biocthis/articles/zh_CN/biocthis_zh_CN.html#after-a-new-bioconductor-release

## 本模板由 https://lcolladotor.github.io/biocthis/ 生成
