## 前のステップを飛ばしましたか？パッケージを作成するステップです
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## ********************
## Git と GitHub を設定する
## ********************

## このスクリプトの各ステップの詳しい説明は、こちらを参照してください：
## https://lcolladotor.github.io/biocthis/articles/ja/biocthis_dev_scripts_ja.html#git-github-setup

## Bioconductor では *.Rproj ファイルが許可されていないので、
## 最初にこれらを無視するように設定します
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## commit を作成するオプションを選び、次に RStudio を再起動するオプションを選んでください
## git をインストールしていない場合は、https://happygitwithr.com/ の
## "Happy Git and GitHub for the useR" を読むととても役に立ちます。

## 再起動したら、Git のデフォルトの branch の名前を "devel" に変更します。
## これが Bioconductor の新しい標準だからです。このステップは飛ばせますが、
## その場合は後でより複雑なコマンドを使う必要があります。
## ですので、Git の "devel" branch を使うことを強くおすすめします！
usethis::git_default_branch_rename(to = "devel")

## 次に、ローカルの git リポジトリを GitHub に接続します。
## `organisation` や `private` 引数を使うとよいかもしれません
args(usethis::use_github)

## use_github() を初めて実行する場合は、次も実行する必要があるかもしれません：
usethis::gh_token_help()
## 上のコマンドは、次のページを読むことをすすめてきます：
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## ここには、R と GitHub の接続を設定するための、usethis の作者による
## 最新の推奨事項が書かれています。
usethis::create_github_token()
gitcreds::gitcreds_set()
## パスワードではなく、GitHub の token を入力してください！そうしないと、
## 次の問題が起こる可能性があります：https://github.com/r-lib/usethis/issues/1347

## 状況によっては、gitcreds::gitcreds_set() が動かないことがあります。例えば、
## https://github.com/r-lib/gitcreds/issues/29 で議論されているように、
## gitcreds::gitcreds_set() は Linux に対応していません。その場合は、
## 以前の方法で .Renviron ファイルを次のような内容に編集する必要があります
## （最後の空行に注意してください！）：
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## その後、R セッションを再起動してください。
rstudioapi::restartSession()
## .Renviron ファイルの編集は、現在は強く非推奨です。gitcreds が提供する
## より安全な方法とは違い、GitHub の個人アクセストークン (PAT) を
## プレーンテキストで保存してしまうからです。

## では use_github() を実行してください
usethis::use_github()
## 表示される指示に従ってください。例えば、ターミナルで次を実行します：
## git push --set-upstream origin devel

## 次のステップへ：パッケージの主要なファイルを設定する
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## このテンプレートは https://lcolladotor.github.io/biocthis/ で作成されました
