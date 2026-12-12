## Você pulou o passo anterior? Aquele de configurar os arquivos principais do
## seu pacote de R.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## **************************************************
## Atualize o código do seu pacote antes de um commit
## **************************************************

## Para uma explicação detalhada de cada passo deste script, consulte
## https://lcolladotor.github.io/biocthis/articles/pt_BR/biocthis_dev_scripts_pt_BR.html#update

## Mude automaticamente o estilo do código do seu pacote para um formato
## compatível com o Bioconductor
## Repare que você pode combinar esta função com o botão "Reformat code" do
## RStudio, no menu da varinha mágica. O atalho de teclado é
## macOS: shift + command + A
## Windows: shift + control + A
styler::style_pkg(transformers = biocthis::bioc_style())
styler::style_dir(usethis::proj_path("dev"), transformers = biocthis::bioc_style())
styler::style_dir(
    usethis::proj_path("vignettes"),
    transformers = biocthis::bioc_style(),
    filetype = "Rmd"
)
styler::style_file(usethis::proj_path("README.Rmd"), transformers = biocthis::bioc_style())

## Gere novamente os arquivos de documentação
devtools::document()

## Talvez você também precise atualizar o README.md renderizando novamente o
## arquivo README.Rmd.
devtools::build_readme()

## Depois de uma nova versão do Bioconductor (geralmente em abril e em
## outubro), verifique o que você talvez precise atualizar (normalmente nada) em
## https://lcolladotor.github.io/biocthis/articles/pt_BR/biocthis_pt_BR.html#after-a-new-bioconductor-release

## Este modelo foi criado com https://lcolladotor.github.io/biocthis/
