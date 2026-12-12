## 前のステップを飛ばしましたか？Git と GitHub を設定するステップです
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ***********************************************************
## Bioconductor に対応したパッケージの主要なファイルを設定する
## ***********************************************************

## このスクリプトの各ステップの詳しい説明は、こちらを参照してください：
## https://lcolladotor.github.io/biocthis/articles/ja/biocthis_dev_scripts_ja.html#core-files

## パッケージの DESCRIPTION ファイルを編集します
## 詳しくは https://r-pkgs.org/description.html と
## http://contributions.bioconductor.org/description.html を参照してください

## 例として https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## を参照してください。

## 少なくともバージョンを 0.99.0（またはそれ以下）に変更する必要があります。
## これが Bioconductor で使う必要のあるバージョン番号だからです。

## biocViews フィールドも追加しましょう。例えば：
## biocViews: Software

## 多くの Bioconductor パッケージは次のライセンスを使っています：
## license: Artistic-2.0

## Date フィールドも追加するとよいでしょう。パッケージの引用情報を作成する
## ときに使われます。YYYY-MM-DD 形式を使ってください。例えば：
## Date: 2020-04-29

## この関数が、これらのデフォルト値をすべて設定してくれます
biocthis::use_bioc_description()
## ただし、一部はまだ手動で編集する必要があります
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## README.Rmd ファイルを作成します
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## 必要に応じて編集してください。devtools::build() や RStudio の
## キーボードショートカットでパッケージをインストールしてもよいでしょう：
## macOS：command + shift + B
## Windows：control + shift + B

## README.Rmd ファイルの `knit` ボタンをクリックして、README.md ファイルを
## 作成します。

## NEWS.md ファイルを追加します
## Bioconductor の NEWS ファイルについて詳しくは
## http://bioconductor.org/developers/package-guidelines/#news を参照してください。
biocthis::use_bioc_news_md()

## ユーザーとコントリビューター向けの情報を追加します
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## README.Rmd ファイルにバッジ (badges) を追加します
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## 注意：Bioconductor パッケージが実験データ、アノテーション、または workflow の
## パッケージの場合は、作成されたバッジを編集する必要があります！
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## テストを使えるようにします
usethis::use_testthat()
usethis::use_test("example_test") ## covr を実行するには少なくとも 1 つのテストが必要です
usethis::use_coverage()

## README.Rmd ファイルを再度 knit して、README.md ファイルを更新します
devtools::build_readme()

## vignette のテンプレートを追加します。Bioconductor パッケージのドキュメントは
## 英語なので、タイトルは英語になっています。
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## パッケージにデータを含める場合は、まず Bioconductor のガイドライン
## https://contributions.bioconductor.org/data.html を確認してください。
## 次に、データの作成方法を記録するスクリプトを inst/scripts/ に作成します。
## このスクリプトは最後に、DESCRIPTION ファイルで LazyData: true を設定せずに
## データを data/ に保存します：
# biocthis::use_bioc_data_raw("my_data")

## パッケージをチェックするための、Bioconductor に対応した GitHub Actions の
## workflow を追加します。このスクリプトの残りの部分に対応する pkgdown と
## testthat のステップが有効になります。
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## https://github.com/{{github_spec_lowercase}}/settings/actions にアクセスして、
## 次を有効にする必要があります：
## > Workflow permissions > Read and write permissions
## その後 "Save" をクリックしてから、このスクリプトの手順を続けてください。

## biocthis::use_bioc_github_action() にはこれらすべてのオプションに対応する
## 引数がありますが、それらを使わなかった場合で：
## * パッケージに testthat のテストがない場合は：has_testthat = 'false'
## * covr のステップを実行したくない場合は：run_covr = 'false'
## * pkgdown を使いたくない場合は：run_pkgdown = 'false'
## * docker イメージをビルドしたくない場合は：run_docker = 'false'
## * 一部の OS でのみテストしたい場合は、check_os を編集します。例えば：
##   check_os = 'linux'（デフォルトは 'linux, macOS, windows'）
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## git のグローバル設定を行います
usethis::edit_git_config()
## GitHub アカウントと一致する情報を使ってください
## 内容の例（インデントは 4 スペース）：
# [user]
#     name = Your Full Name
#     email = your.email@somewhere.com
#

## pkgdown の css ファイルを設定します
biocthis::use_bioc_pkgdown_css()

## ドキュメントのウェブサイトを作成する前に、パッケージをローカルにインストールします
devtools::install()

## ************************* 警告ここから *********************************
## 警告：次の関数を実行する前に git commit してください！
## そうしないと、作業内容が失われる可能性があります！！！
## ************************* 警告ここまで *********************************
##
## GitHub Actions からの自動更新が動くように、少なくとも一度はローカルで
## pkgdown を使ってデプロイしてください。これにより、GitHub リポジトリに
## gh-pages branch が作成され、pkgdown がそれを認識して後で使えるようになります。
pkgdown::deploy_to_branch() ## 実行する前に上の警告を確認してください！

## パッケージ開発について詳しくは、次を参照してください：
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## 次のステップへ："git commit" の前にパッケージのコードを更新する
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## このテンプレートは https://lcolladotor.github.io/biocthis/ で作成されました
