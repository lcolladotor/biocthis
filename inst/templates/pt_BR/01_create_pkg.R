## ******************
## Crie o pacote de R
## ******************

## Para uma explicação detalhada de cada passo deste script, consulte
## https://lcolladotor.github.io/biocthis/articles/pt_BR/biocthis_dev_scripts_pt_BR.html#create-pkg

## Para começar, instale o R a partir de https://cran.r-project.org/
## e o RStudio Desktop a partir de https://posit.co/download/rstudio-desktop/
## Ambos são gratuitos.

## Depois, abra o RStudio, já que o código que você vai rodar funciona melhor
## dentro do RStudio por ser interativo.

## Em seguida, talvez você precise instalar vários pacotes de R, o que pode ser
## feito com o código a seguir, que só instala os que você ainda não tem:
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
## O BiocManager instala pacotes tanto do CRAN quanto do Bioconductor. Para
## verificar se os pacotes que você já tinha estão atualizados, use:
BiocManager::valid()
## Caso você queira a versão de desenvolvimento do biocthis a partir do GitHub
# BiocManager::install("lcolladotor/biocthis")

## Aqui vai um resumo bem rápido de para que servem esses pacotes:
## * available: para verificar o nome do seu pacote
## * BiocCheck: para verificar se o seu pacote segue as diretrizes do
##   Bioconductor
## * BiocManager: para instalar pacotes do Bioconductor
## * BiocStyle: para dar estilo à sua vinheta e criar links para outros pacotes
## * devtools: para desenvolver pacotes de R
## * knitr: para criar a sua vinheta
## * pkgdown: para criar sites de documentação muito bonitos
## * RefManageR: para citar outros pacotes na vinheta do seu pacote
## * rmarkdown: para criar o README.md e processar a sua vinheta
## * rstudioapi: para navegar entre arquivos no RStudio
## * sessioninfo: para obter informações detalhadas da sua sessão de R, úteis
##   para você e para os seus usuários
## * usethis: para criar modelos que vão dar um grande impulso ao trabalho no
##   seu pacote de R


## Os nomes de pacotes seguem certas regras. Você também pode usar:
available::available("{{Package}}")
## para verificar se ninguém mais está usando o nome do seu pacote e se ele não
## tem um significado que você talvez não conheça.

usethis::create_package("{{Package}}")
## Isso abre uma nova janela no RStudio

## Observação: se você cria pacotes com frequência, consulte a ajuda de
## usethis::use_description() para saber como configurar no R alguns dos seus
## dados de autor(a) por padrão.

## Adicione os arquivos para desenvolver o seu pacote com o biocthis. Estes
## scripts também estão disponíveis em outros idiomas, como inglês (en), com o
## código abaixo. Consulte ?biocthis::use_bioc_pkg_templates para ver todos os
## idiomas.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Passe para o próximo passo: configurar o Git e o GitHub para o seu pacote
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Este modelo foi criado com https://lcolladotor.github.io/biocthis/
