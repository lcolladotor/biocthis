## 錯過了上一步嗎？就是設定 Git 和 GitHub 的那一步
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ***************************************
## 設定適用於 Bioconductor 的套件核心檔案
## ***************************************

## 關於本腳本中每個步驟的詳細說明，請參閱
## https://lcolladotor.github.io/biocthis/articles/zh_TW/biocthis_dev_scripts_zh_TW.html#core-files

## 編輯套件的 DESCRIPTION 檔案
## 詳情請參閱 https://r-pkgs.org/description.html
## 以及 http://contributions.bioconductor.org/description.html

## 範例請參閱 https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION

## 你至少需要把版本號碼改為 0.99.0（或更低），
## 因為這是在 Bioconductor 中需要使用的版本號碼。

## 你還需要加入 biocViews 欄位，例如：
## biocViews: Software

## 許多 Bioconductor 套件使用以下授權條款：
## license: Artistic-2.0

## 你可能還需要加入 Date 欄位，它會在產生套件的引用資訊時使用。
## 請使用 YYYY-MM-DD 格式。例如：
## Date: 2020-04-29

## 這個函式會為你設定所有這些預設值
biocthis::use_bioc_description()
## 不過，你仍然需要手動編輯其中的一些部分
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## 建立 README.Rmd 檔案
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## 視需要進行編輯。你可能還需要使用 devtools::build()
## 或 RStudio 的鍵盤快捷鍵安裝你的套件：
## macOS：command + shift + B
## Windows：control + shift + B

## 點選 README.Rmd 檔案中的 `knit` 按鈕來產生 README.md 檔案。

## 加入 NEWS.md 檔案
## 關於 Bioconductor 中 NEWS 檔案的詳情，請參閱
## http://bioconductor.org/developers/package-guidelines/#news
biocthis::use_bioc_news_md()

## 為使用者和貢獻者加入資訊
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## 在 README.Rmd 檔案中加入徽章 (badges)
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## 注意：如果你的 Bioconductor 套件是實驗資料套件、註解套件或 workflow 套件，
## 你需要編輯產生的徽章！
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## 啟用測試
usethis::use_testthat()
usethis::use_test("example_test") ## 至少需要一個測試才能執行 covr
usethis::use_coverage()

## 重新 knit README.Rmd 檔案以更新 README.md 檔案
devtools::build_readme()

## 加入 vignette 範本。它的標題是英文的，因為 Bioconductor 套件的說明文件使用英文。
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## 如果你的套件將包含資料，請先查看 Bioconductor 的規範：
## https://contributions.bioconductor.org/data.html。然後在 inst/scripts/ 中
## 建立一個腳本來記錄你是如何產生資料的，腳本最後將資料儲存到 data/ 中，
## 並且不要在 DESCRIPTION 檔案中設定 LazyData: true：
# biocthis::use_bioc_data_raw("my_data")

## 加入一個適用於 Bioconductor 的 GitHub Actions workflow 來檢查你的套件。
## 這會啟用與本腳本其餘部分對應的 pkgdown 和 testthat 步驟。
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## 你需要前往 https://github.com/{{github_spec_lowercase}}/settings/actions
## 並啟用：
## > Workflow permissions > Read and write permissions
## 然後點選 "Save"，再繼續本腳本中的步驟。

## 雖然 biocthis::use_bioc_github_action() 有對應所有這些選項的參數，
## 但如果你沒有使用這些參數，並且：
## * 你的套件沒有 testthat 測試，請使用：has_testthat = 'false'
## * 你不想執行 covr 步驟，請使用：run_covr = 'false'
## * 你不想使用 pkgdown，請使用：run_pkgdown = 'false'
## * 你不想建置 docker 映像檔，請使用：run_docker = 'false'
## * 你只想在部分作業系統上測試，請編輯 check_os，例如：
##   check_os = 'linux'（預設值是 'linux, macOS, windows'）
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## 設定 git 的全域設定
usethis::edit_git_config()
## 使用與你的 GitHub 帳號一致的資訊
## 範例內容（縮排 4 個空格）：
# [user]
#     name = 你的全名
#     email = your.email@somewhere.com
#

## 設定 pkgdown 的 css 檔案
biocthis::use_bioc_pkgdown_css()

## 在建置說明文件網站之前，先在本機安裝你的套件
devtools::install()

## ************************* 警告開始 *********************************
## 警告：執行下一個函式之前，請先進行 git commit！
## 否則你可能會失去你的工作成果！！！
## ************************* 警告結束 *********************************
##
## 至少在本機使用 pkgdown 部署一次，這樣來自 GitHub Actions 的自動更新
## 才能正常運作。這會在你的 GitHub 儲存庫中建立 gh-pages branch，
## 讓 pkgdown 能夠辨識並在之後使用它。
pkgdown::deploy_to_branch() ## 執行之前請查看上面的警告！

## 關於套件開發的更多詳情，請參閱：
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## 進入下一步：在 "git commit" 之前更新你的套件程式碼
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## 本範本是使用 https://lcolladotor.github.io/biocthis/ 產生的
