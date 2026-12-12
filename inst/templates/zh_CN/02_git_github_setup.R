## 错过了上一步吗？就是创建包的那一步
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## ********************
## 设置 Git 和 GitHub
## ********************

## 关于本脚本中每个步骤的详细说明，请参阅
## https://lcolladotor.github.io/biocthis/articles/zh_CN/biocthis_dev_scripts_zh_CN.html#git-github-setup

## 注意 Bioconductor 不允许包中有 *.Rproj 文件，
## 所以我们必须首先忽略它们
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## 选择进行 commit 的选项，然后选择重启 RStudio
## 如果你还没有安装 git，建议阅读
## "Happy Git and GitHub for the useR"：https://happygitwithr.com/。

## 重启之后，我们需要把 Git 的默认 branch 改名为 "devel"，
## 因为这是 Bioconductor 的新标准。你可以跳过这一步，
## 但以后就需要使用更复杂的命令。所以我们强烈建议你使用 "devel" 这个 Git branch！
usethis::git_default_branch_rename(to = "devel")

## 接下来，我们把你的本地 git 仓库连接到 GitHub。
## 你可能会用到 `organisation` 和 `private` 参数
args(usethis::use_github)

## 如果这是你第一次运行 use_github()，你可能还需要运行：
usethis::gh_token_help()
## 上面的命令会建议你阅读
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## 其中有 usethis 作者关于如何设置 R 与 GitHub 连接的最新建议。
usethis::create_github_token()
gitcreds::gitcreds_set()
## 请输入你的 GitHub token，而不是你的密码！否则你可能会遇到这个问题：
## https://github.com/r-lib/usethis/issues/1347

## 在某些情况下，gitcreds::gitcreds_set() 可能无法使用。例如，
## 如 https://github.com/r-lib/gitcreds/issues/29 中所讨论的，
## gitcreds::gitcreds_set() 不支持 Linux。在这种情况下，你需要使用旧的方法，
## 编辑你的 .Renviron 文件，内容如下（注意末尾的空行！）：
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## 然后重启你的 R 会话。
rstudioapi::restartSession()
## 现在强烈不建议编辑 .Renviron 文件，因为它会以纯文本形式保存你的
## GitHub 个人访问令牌 (PAT)，而不是使用 gitcreds 提供的更安全的方法。

## 现在运行 use_github()
usethis::use_github()
## 按照提示操作，例如在终端中运行：
## git push --set-upstream origin devel

## 进入下一步：设置包的核心文件
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## 本模板由 https://lcolladotor.github.io/biocthis/ 生成
