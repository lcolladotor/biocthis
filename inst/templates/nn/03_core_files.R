## Hoppa du over det førre steget? Det om å setje opp Git og GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## *************************************************************
## Set opp kjernefilene for den Bioconductor-vennlege pakken din
## *************************************************************

## For ei detaljert forklaring av kvart steg i dette skriptet (på engelsk), sjå
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Rediger DESCRIPTION-fila til pakken din
## Sjå https://r-pkgs.org/description.html for detaljar
## og òg http://contributions.bioconductor.org/description.html

## Sjå https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## for eit døme.

## Du vil i alle fall endre versjonen til 0.99.0 (eller lågare), sidan det er
## versjonsnummeret du må bruke i Bioconductor.

## Du vil òg leggje til feltet biocViews, til dømes:
## biocViews: Software

## Mange Bioconductor-pakkar brukar denne lisensen:
## license: Artistic-2.0

## Du vil kanskje òg leggje til feltet Date, som blir brukt når
## siteringsinformasjonen for pakken blir laga. Bruk formatet ÅÅÅÅ-MM-DD.
## Til dømes:
## Date: 2020-04-29

## Denne funksjonen set alle desse standardverdiane for deg
biocthis::use_bioc_description()
## Men du må framleis redigere delar av fila for hand
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Lag README.Rmd-fila di
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Rediger ho etter behov. Du vil kanskje òg installere pakken din med
## devtools::build() eller med tastatursnarvegen i RStudio:
## macOS: command + shift + B
## Windows: control + shift + B

## Klikk på `knit`-knappen i README.Rmd-fila di for å lage README.md-fila.

## Legg til ei NEWS.md-fil
## Sjå http://bioconductor.org/developers/package-guidelines/#news for meir
## om NEWS-filer i Bioconductor.
biocthis::use_bioc_news_md()

## Legg til informasjon for brukarar og bidragsytarar
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Legg til merke (badges) i README.Rmd-fila
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## MERK: Om Bioconductor-pakken din er ein eksperimentdata-, annotasjons- eller
## workflow-pakke, må du redigere merket som blir laga!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Slå på bruk av testar
usethis::use_testthat()
usethis::use_test("example_test") ## Du treng minst éin test for å køyre covr
usethis::use_coverage()

## Knit README.Rmd-fila di på nytt for å oppdatere README.md-fila
devtools::build_readme()

## Legg til ein mal for ein vignett. Tittelen er på engelsk, sidan
## dokumentasjonen til Bioconductor-pakkar er på engelsk.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Om pakken din skal innehalde data, sjå først retningslinjene til
## Bioconductor på https://contributions.bioconductor.org/data.html. Lag så
## eit skript i inst/scripts/ som dokumenterer korleis du laga dataa dine, og
## som til slutt lagrar dei i data/ utan å setje LazyData: true i
## DESCRIPTION-fila di:
# biocthis::use_bioc_data_raw("my_data")

## Legg til ein Bioconductor-vennleg GitHub Actions-workflow for å sjekke
## pakken din. Dette slår på pkgdown- og testthat-stega som passar med resten
## av dette skriptet.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Du må gå til https://github.com/{{github_spec_lowercase}}/settings/actions
## og slå på:
## > Workflow permissions > Read and write permissions
## Klikk så på "Save" før du held fram med instruksjonane i dette skriptet.

## Sjølv om biocthis::use_bioc_github_action() har argument for alle desse
## vala, kan du gjere dette om du ikkje brukte dei, og:
## * pakken din ikkje har testthat-testar, bruk: has_testthat = 'false'
## * du ikkje vil køyre covr-steget, bruk: run_covr = 'false'
## * du ikkje vil bruke pkgdown, bruk: run_pkgdown = 'false'
## * du ikkje vil byggje eit docker-bilete, bruk: run_docker = 'false'
## * du berre vil teste på nokre operativsystem, rediger check_os, til dømes:
##   check_os = 'linux' (standard er 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Set opp den globale git-konfigurasjonen din
usethis::edit_git_config()
## Bruk informasjonen som passar med GitHub-kontoen din
## Døme på innhald (innrykk på 4 mellomrom):
# [user]
#     name = Det fulle namnet ditt
#     email = din.epost@ein.stad.com
#

## Set opp css-fila di for pkgdown
biocthis::use_bioc_pkgdown_css()

## Installer pakken din lokalt før du byggjer nettstaden med dokumentasjonen
devtools::install()

## ************************* ÅTVARING BYRJAR *******************************
## ÅTVARING: gjer ein git commit før du køyrer den neste funksjonen!
## Elles kan du miste arbeidet ditt!!!
## ************************* ÅTVARING SLUTTAR ******************************
##
## Publiser (deploy) med pkgdown minst éin gong lokalt, slik at dei automatiske
## oppdateringane frå GitHub Actions fungerer. Dette lagar gh-pages-branchen i
## GitHub-repoet ditt på ein slik måte at pkgdown kjenner han att og kan
## bruke han seinare.
pkgdown::deploy_to_branch() ## Sjå ÅTVARINGA ovanfor før du køyrer dette!

## For meir om pakkeutvikling, sjå:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Gå vidare til neste steg: oppdater koden i pakken din før ein "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Denne malen vart laga med https://lcolladotor.github.io/biocthis/
