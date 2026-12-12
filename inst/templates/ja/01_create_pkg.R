## ********************
## R パッケージを作成する
## ********************

## このスクリプトの各ステップの詳しい説明は、こちらを参照してください：
## https://lcolladotor.github.io/biocthis/articles/ja/biocthis_dev_scripts_ja.html#create-pkg

## まず、https://cran.r-project.org/ から R を、
## https://posit.co/download/rstudio-desktop/ から RStudio Desktop を
## インストールしてください。どちらも無料でインストールできます。

## 次に、RStudio を開いてください。これから実行するコードは対話的なので、
## RStudio の中で実行するのが最適です。

## 次に、いくつかの R パッケージをインストールする必要があるかもしれません。
## 以下のコードは、まだインストールしていないパッケージだけをインストールします：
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
## BiocManager は CRAN と Bioconductor の両方からパッケージをインストールします。
## すでにインストール済みのパッケージが最新かどうかを確認するには、次を使います：
BiocManager::valid()
## GitHub から biocthis の開発版をインストールしたい場合
# BiocManager::install("lcolladotor/biocthis")

## これらのパッケージの用途を簡単にまとめると：
## * available：パッケージ名を確認する
## * BiocCheck：パッケージが Bioconductor のガイドラインに従っているか確認する
## * BiocManager：Bioconductor のパッケージをインストールする
## * BiocStyle：vignette の体裁を整え、他のパッケージへのリンクを作る
## * devtools：R パッケージを開発する
## * knitr：vignette を作成する
## * pkgdown：見やすいドキュメントのウェブサイトを作成する
## * RefManageR：パッケージの vignette で他のパッケージを引用する
## * rmarkdown：README.md を作成し、vignette を処理する
## * rstudioapi：RStudio でファイル間を移動する
## * sessioninfo：あなたとユーザーに役立つ、R セッションの詳しい情報を表示する
## * usethis：R パッケージの作業をすぐに始められるテンプレートを作成する


## パッケージ名にはいくつかのルールがあります。次のコードも使えます：
available::available("{{Package}}")
## パッケージ名がすでに使われていないか、また知らない意味を持っていないかを
## 確認できます。

usethis::create_package("{{Package}}")
## これで RStudio の新しいウィンドウが開きます

## 注意：パッケージをよく作成する場合は、usethis::use_description() の
## ヘルプを参照して、R で作者情報のデフォルトを設定する方法を確認してください。

## biocthis のパッケージ開発用ファイルを追加します。これらのスクリプトは、
## 英語 (en) など他の言語でも利用でき、下のコードで作成できます。
## すべての言語は ?biocthis::use_bioc_pkg_templates で確認してください。
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## 次のステップへ：パッケージの Git と GitHub を設定する
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## このテンプレートは https://lcolladotor.github.io/biocthis/ で作成されました
