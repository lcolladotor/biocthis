## 前のステップを飛ばしましたか？R パッケージの主要なファイルを設定する
## ステップです。
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## ********************************************
## commit する前にパッケージのコードを更新する
## ********************************************

## このスクリプトの各ステップの詳しい説明は、こちらを参照してください：
## https://lcolladotor.github.io/biocthis/articles/ja/biocthis_dev_scripts_ja.html#update

## パッケージのコードを、Bioconductor に対応したスタイルに自動で整形します
## この関数は、RStudio の魔法の杖のドロップダウンメニューにある
## "Reformat code" ボタンと組み合わせて使えます。キーボードショートカットは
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

## ドキュメントのファイルを作り直します
devtools::document()

## README.Rmd ファイルを再度レンダリングして、README.md を更新する必要が
## あるかもしれません。
devtools::build_readme()

## Bioconductor の新しいリリースの後（通常は 4 月と 10 月）は、更新が必要な
## ものがないか（通常は何もありません）次のページで確認してください：
## https://lcolladotor.github.io/biocthis/articles/ja/biocthis_ja.html#after-a-new-bioconductor-release

## このテンプレートは https://lcolladotor.github.io/biocthis/ で作成されました
