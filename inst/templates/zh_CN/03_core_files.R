## 错过了上一步吗？就是设置 Git 和 GitHub 的那一步
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ***************************************
## 设置适用于 Bioconductor 的包的核心文件
## ***************************************

## 关于本脚本中每个步骤的详细说明，请参阅
## https://lcolladotor.github.io/biocthis/articles/zh_CN/biocthis_dev_scripts_zh_CN.html#core-files

## 编辑包的 DESCRIPTION 文件
## 详情请参阅 https://r-pkgs.org/description.html
## 以及 http://contributions.bioconductor.org/description.html

## 示例请参阅 https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION

## 你至少需要把版本号改为 0.99.0（或更低），
## 因为这是在 Bioconductor 中需要使用的版本号。

## 你还需要添加 biocViews 字段，例如：
## biocViews: Software

## 许多 Bioconductor 包使用以下许可证：
## license: Artistic-2.0

## 你可能还需要添加 Date 字段，它会在生成包的引用信息时使用。
## 请使用 YYYY-MM-DD 格式。例如：
## Date: 2020-04-29

## 这个函数会为你设置所有这些默认值
biocthis::use_bioc_description()
## 不过，你仍然需要手动编辑其中的一些部分
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## 创建 README.Rmd 文件
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## 根据需要进行编辑。你可能还需要使用 devtools::build()
## 或 RStudio 的快捷键安装你的包：
## macOS：command + shift + B
## Windows：control + shift + B

## 点击 README.Rmd 文件中的 `knit` 按钮来生成 README.md 文件。

## 添加 NEWS.md 文件
## 关于 Bioconductor 中 NEWS 文件的详情，请参阅
## http://bioconductor.org/developers/package-guidelines/#news
biocthis::use_bioc_news_md()

## 为用户和贡献者添加信息
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## 在 README.Rmd 文件中添加徽章 (badges)
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## 注意：如果你的 Bioconductor 包是实验数据包、注释包或 workflow 包，
## 你需要编辑生成的徽章！
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## 启用测试
usethis::use_testthat()
usethis::use_test("example_test") ## 至少需要一个测试才能运行 covr
usethis::use_coverage()

## 重新 knit README.Rmd 文件以更新 README.md 文件
devtools::build_readme()

## 添加 vignette 模板。它的标题是英文的，因为 Bioconductor 包的文档使用英文。
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## 如果你的包将包含数据，请先查看 Bioconductor 的规范：
## https://contributions.bioconductor.org/data.html。然后在 inst/scripts/ 中
## 创建一个脚本来记录你是如何生成数据的，脚本最后将数据保存到 data/ 中，
## 并且不要在 DESCRIPTION 文件中设置 LazyData: true：
# biocthis::use_bioc_data_raw("my_data")

## 添加一个适用于 Bioconductor 的 GitHub Actions workflow 来检查你的包。
## 这会启用与本脚本其余部分对应的 pkgdown 和 testthat 步骤。
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## 你需要访问 https://github.com/{{github_spec_lowercase}}/settings/actions
## 并启用：
## > Workflow permissions > Read and write permissions
## 然后点击 "Save"，再继续本脚本中的步骤。

## 虽然 biocthis::use_bioc_github_action() 有对应所有这些选项的参数，
## 但如果你没有使用这些参数，并且：
## * 你的包没有 testthat 测试，请使用：has_testthat = 'false'
## * 你不想运行 covr 步骤，请使用：run_covr = 'false'
## * 你不想使用 pkgdown，请使用：run_pkgdown = 'false'
## * 你不想构建 docker 镜像，请使用：run_docker = 'false'
## * 你只想在部分操作系统上测试，请编辑 check_os，例如：
##   check_os = 'linux'（默认值是 'linux, macOS, windows'）
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## 设置 git 的全局配置
usethis::edit_git_config()
## 使用与你的 GitHub 账户一致的信息
## 示例内容（缩进 4 个空格）：
# [user]
#     name = 你的全名
#     email = your.email@somewhere.com
#

## 设置 pkgdown 的 css 文件
biocthis::use_bioc_pkgdown_css()

## 在构建文档网站之前，先在本地安装你的包
devtools::install()

## ************************* 警告开始 *********************************
## 警告：运行下一个函数之前，请先进行 git commit！
## 否则你可能会丢失你的工作！！！
## ************************* 警告结束 *********************************
##
## 至少在本地使用 pkgdown 部署一次，这样来自 GitHub Actions 的自动更新
## 才能正常工作。这会在你的 GitHub 仓库中创建 gh-pages branch，
## 使 pkgdown 能够识别并在之后使用它。
pkgdown::deploy_to_branch() ## 运行之前请查看上面的警告！

## 关于包开发的更多详情，请参阅：
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## 进入下一步：在 "git commit" 之前更新你的包的代码
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## 本模板由 https://lcolladotor.github.io/biocthis/ 生成
