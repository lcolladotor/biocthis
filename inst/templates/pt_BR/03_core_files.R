## Você pulou o passo anterior? Aquele de configurar o Git e o GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ******************************************************************
## Configure os arquivos principais do seu pacote para o Bioconductor
## ******************************************************************

## Para uma explicação detalhada de cada passo deste script, consulte
## https://lcolladotor.github.io/biocthis/articles/pt_BR/biocthis_dev_scripts_pt_BR.html#core-files

## Edite o arquivo DESCRIPTION do seu pacote
## Consulte https://r-pkgs.org/description.html para mais detalhes
## assim como http://contributions.bioconductor.org/description.html

## Consulte https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## para ver um exemplo.

## No mínimo, você vai querer mudar a versão para 0.99.0 (ou menor), já que
## esse é o número de versão que você vai precisar usar com o Bioconductor.

## Você também vai querer adicionar o campo biocViews, por exemplo:
## biocViews: Software

## Muitos pacotes do Bioconductor usam a seguinte licença:
## license: Artistic-2.0

## Talvez você também queira adicionar o campo Date, que é usado ao criar as
## informações de citação do pacote. Use o formato AAAA-MM-DD. Por exemplo:
## Date: 2020-04-29

## Esta função configura todos esses valores para você
biocthis::use_bioc_description()
## No entanto, você ainda precisa editar algumas partes manualmente
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Crie o seu arquivo README.Rmd
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Edite-o conforme necessário. Talvez você também queira instalar o seu pacote
## com devtools::build() ou com o atalho de teclado do RStudio:
## macOS: command + shift + B
## Windows: control + shift + B

## Clique no botão `knit` do seu arquivo README.Rmd para criar o arquivo
## README.md.

## Adicione um arquivo NEWS.md
## Consulte http://bioconductor.org/developers/package-guidelines/#news para
## mais detalhes sobre os arquivos NEWS no Bioconductor.
biocthis::use_bioc_news_md()

## Adicione informações para os seus usuários e para quem quiser contribuir
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Adicione selos (badges) ao seu arquivo README.Rmd
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## OBSERVAÇÃO: se o seu pacote do Bioconductor for de dados experimentais, de
## anotação ou um workflow, você vai precisar editar os selos resultantes!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Habilite o uso de testes
usethis::use_testthat()
usethis::use_test("example_test") ## É preciso pelo menos um teste para rodar o covr
usethis::use_coverage()

## Faça o knit do seu README.Rmd de novo para atualizar o seu arquivo README.md
devtools::build_readme()

## Adicione um modelo de vinheta. O título dela está em inglês, já que a
## documentação dos pacotes do Bioconductor é em inglês.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Se o seu pacote for incluir dados, primeiro consulte as diretrizes do
## Bioconductor em https://contributions.bioconductor.org/data.html. Depois crie
## um script em inst/scripts/ para documentar como você criou os seus dados,
## que termina salvando-os em data/ sem definir LazyData: true no seu arquivo
## DESCRIPTION:
# biocthis::use_bioc_data_raw("my_data")

## Adicione um workflow de GitHub Actions compatível com o Bioconductor para
## verificar o seu pacote. Isso habilita os passos de pkgdown e testthat que
## correspondem ao resto deste script.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Você vai precisar ir até https://github.com/{{github_spec_lowercase}}/settings/actions
## e habilitar:
## > Workflow permissions > Read and write permissions
## Depois clique em "Save" antes de continuar com as instruções deste script.

## Embora biocthis::use_bioc_github_action() tenha argumentos para todas essas
## opções, se você não os usou e:
## * o seu pacote não tem testes de testthat, use: has_testthat = 'false'
## * você não quer rodar o passo de covr, use: run_covr = 'false'
## * você não quer usar o pkgdown, use: run_pkgdown = 'false'
## * você não quer construir uma imagem de docker, use: run_docker = 'false'
## * você quer testar só em alguns sistemas operacionais, edite check_os, como:
##   check_os = 'linux' (o padrão é 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Configure o seu arquivo global de configuração do git
usethis::edit_git_config()
## Use as informações que correspondem à sua conta do GitHub
## Exemplo de conteúdo (com recuo de 4 espaços):
# [user]
#     name = Seu Nome Completo
#     email = seu.email@algum.lugar.com
#

## Configure o seu arquivo css do pkgdown
biocthis::use_bioc_pkgdown_css()

## Instale o seu pacote localmente antes de construir o site de documentação
devtools::install()

## ************************* INÍCIO DO AVISO *********************************
## AVISO: faça um git commit antes de rodar a próxima função!
## Caso contrário, você pode perder o seu trabalho!!!
## ************************* FIM DO AVISO ************************************
##
## Faça o deploy com o pkgdown pelo menos uma vez localmente para que as
## atualizações automáticas a partir do GitHub Actions funcionem. Isso cria o
## branch gh-pages no seu repositório do GitHub de tal forma que o pkgdown o
## reconheça e possa usá-lo depois.
pkgdown::deploy_to_branch() ## Leia o AVISO acima antes de rodar isto!

## Para mais detalhes sobre como desenvolver pacotes, consulte:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Passe para o próximo passo: atualizar o código do seu pacote antes de um "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Este modelo foi criado com https://lcolladotor.github.io/biocthis/
