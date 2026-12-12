## 錯過了上一步嗎？就是設定 R 套件核心檔案的那一步。
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## ********************************
## 在 commit 之前更新你的套件程式碼
## ********************************

## 關於本腳本中每個步驟的詳細說明，請參閱
## https://lcolladotor.github.io/biocthis/articles/zh_TW/biocthis_dev_scripts_zh_TW.html#update

## 自動將你的套件中的程式碼重新格式化為適用於 Bioconductor 的風格
## 注意，你可以把這個函式與 RStudio 魔術棒下拉式選單中的 "Reformat code"
## 按鈕搭配使用。鍵盤快捷鍵是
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

## 重新產生說明文件檔案
devtools::document()

## 你可能還需要重新轉譯 README.Rmd 檔案來更新 README.md。
devtools::build_readme()

## 在 Bioconductor 發布新版本之後（通常在四月和十月），
## 請在下面的網址查看你可能需要更新的內容（通常什麼都不需要）：
## https://lcolladotor.github.io/biocthis/articles/zh_TW/biocthis_zh_TW.html#after-a-new-bioconductor-release

## 本範本是使用 https://lcolladotor.github.io/biocthis/ 產生的
