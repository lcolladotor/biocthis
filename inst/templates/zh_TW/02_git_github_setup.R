## 錯過了上一步嗎？就是建立套件的那一步
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## ********************
## 設定 Git 和 GitHub
## ********************

## 關於本腳本中每個步驟的詳細說明，請參閱
## https://lcolladotor.github.io/biocthis/articles/zh_TW/biocthis_dev_scripts_zh_TW.html#git-github-setup

## 注意 Bioconductor 不允許套件中有 *.Rproj 檔案，
## 所以我們必須先忽略它們
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## 選擇進行 commit 的選項，然後選擇重新啟動 RStudio
## 如果你還沒有安裝 git，建議閱讀
## "Happy Git and GitHub for the useR"：https://happygitwithr.com/。

## 重新啟動之後，我們需要把 Git 的預設 branch 重新命名為 "devel"，
## 因為這是 Bioconductor 的新標準。你可以跳過這一步，
## 但之後就需要使用更複雜的指令。所以我們強烈建議你使用 "devel" 這個 Git branch！
usethis::git_default_branch_rename(to = "devel")

## 接下來，我們把你的本機 git 儲存庫連接到 GitHub。
## 你可能會用到 `organisation` 和 `private` 參數
args(usethis::use_github)

## 如果這是你第一次執行 use_github()，你可能還需要執行：
usethis::gh_token_help()
## 上面的指令會建議你閱讀
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## 其中有 usethis 作者關於如何設定 R 與 GitHub 連線的最新建議。
usethis::create_github_token()
gitcreds::gitcreds_set()
## 請輸入你的 GitHub token，而不是你的密碼！否則你可能會遇到這個問題：
## https://github.com/r-lib/usethis/issues/1347

## 在某些情況下，gitcreds::gitcreds_set() 可能無法使用。例如，
## 如 https://github.com/r-lib/gitcreds/issues/29 中所討論的，
## gitcreds::gitcreds_set() 不支援 Linux。在這種情況下，你需要使用舊的方法，
## 編輯你的 .Renviron 檔案，內容如下（注意結尾的空行！）：
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## 然後重新啟動你的 R 工作階段。
rstudioapi::restartSession()
## 現在強烈不建議編輯 .Renviron 檔案，因為它會以純文字形式儲存你的
## GitHub 個人存取權杖 (PAT)，而不是使用 gitcreds 提供的更安全的方法。

## 現在執行 use_github()
usethis::use_github()
## 依照提示操作，例如在終端機中執行：
## git push --set-upstream origin devel

## 進入下一步：設定套件的核心檔案
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## 本範本是使用 https://lcolladotor.github.io/biocthis/ 產生的
