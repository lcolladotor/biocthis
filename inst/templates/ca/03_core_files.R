## T'has saltat el pas anterior? El de configurar Git i GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ******************************************************************
## Configura els fitxers principals del teu paquet per a Bioconductor
## ******************************************************************

## Per a una explicació detallada de cada pas d'aquest script (en anglès), consulta
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Edita el fitxer DESCRIPTION del teu paquet
## Consulta https://r-pkgs.org/description.html per a més detalls
## així com http://contributions.bioconductor.org/description.html

## Consulta https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## per veure'n un exemple.

## Com a mínim, voldràs canviar la versió a 0.99.0 (o inferior), ja que aquest
## és el número de versió que hauràs de fer servir amb Bioconductor.

## També voldràs afegir el camp biocViews, per exemple:
## biocViews: Software

## Molts paquets de Bioconductor fan servir la llicència següent:
## license: Artistic-2.0

## Potser també voldràs afegir el camp Date, que es fa servir en crear la
## informació per citar el teu paquet. Fes servir el format AAAA-MM-DD. Per
## exemple:
## Date: 2020-04-29

## Aquesta funció configura tots aquests valors per tu
biocthis::use_bioc_description()
## Tot i això, encara has d'editar-ne algunes parts a mà
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Crea el teu fitxer README.Rmd
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Edita'l com calgui. Potser també voldràs instal·lar el teu paquet amb
## devtools::build() o amb la drecera de teclat d'RStudio:
## macOS: command + shift + B
## Windows: control + shift + B

## Fes clic al botó `knit` del teu fitxer README.Rmd per crear el fitxer
## README.md.

## Afegeix un fitxer NEWS.md
## Consulta http://bioconductor.org/developers/package-guidelines/#news per a
## més detalls sobre els fitxers NEWS a Bioconductor.
biocthis::use_bioc_news_md()

## Afegeix informació per als teus usuaris i per a qui vulgui contribuir
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Afegeix insígnies (badges) al teu fitxer README.Rmd
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## NOTA: si el teu paquet de Bioconductor és de dades experimentals, d'anotació
## o un workflow, hauràs d'editar les insígnies resultants!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Habilita l'ús de proves (tests)
usethis::use_testthat()
usethis::use_test("example_test") ## Necessites almenys una prova per executar covr
usethis::use_coverage()

## Torna a fer el knit del teu README.Rmd per actualitzar el teu fitxer README.md
devtools::build_readme()

## Afegeix una plantilla de vinyeta. El títol és en anglès, ja que la
## documentació dels paquets de Bioconductor és en anglès.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Si el teu paquet inclourà dades, primer consulta les directrius de
## Bioconductor a https://contributions.bioconductor.org/data.html. Després crea
## un script a inst/scripts/ per documentar com has creat les teves dades, que
## acaba desant-les a data/ sense definir LazyData: true al teu fitxer
## DESCRIPTION:
# biocthis::use_bioc_data_raw("my_data")

## Afegeix un workflow de GitHub Actions compatible amb Bioconductor per
## comprovar el teu paquet. Això habilita els passos de pkgdown i testthat que
## corresponen a la resta d'aquest script.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Hauràs d'anar a https://github.com/{{github_spec_lowercase}}/settings/actions
## i habilitar:
## > Workflow permissions > Read and write permissions
## Després fes clic a "Save" abans de seguir amb les instruccions d'aquest script.

## Tot i que biocthis::use_bioc_github_action() té arguments per a totes
## aquestes opcions, si no els has fet servir i:
## * el teu paquet no té proves de testthat, fes servir: has_testthat = 'false'
## * no vols executar el pas de covr, fes servir: run_covr = 'false'
## * no vols fer servir pkgdown, fes servir: run_pkgdown = 'false'
## * no vols construir una imatge de docker, fes servir: run_docker = 'false'
## * només vols provar en alguns sistemes operatius, edita check_os, com ara:
##   check_os = 'linux' (per defecte és 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Configura el teu fitxer global de configuració de git
usethis::edit_git_config()
## Fes servir la informació que correspon al teu compte de GitHub
## Contingut d'exemple (amb un sagnat de 4 espais):
# [user]
#     name = El Teu Nom Complet
#     email = el.teu.correu@algun.lloc.com
#

## Configura el teu fitxer css de pkgdown
biocthis::use_bioc_pkgdown_css()

## Instal·la el teu paquet localment abans de construir el lloc web de documentació
devtools::install()

## ************************* INICI DE L'AVÍS *********************************
## AVÍS: fes un git commit abans d'executar la funció següent!
## Si no, pots perdre la teva feina!!!
## ************************* FI DE L'AVÍS ************************************
##
## Desplega amb pkgdown almenys una vegada localment perquè funcionin les
## actualitzacions automàtiques des de GitHub Actions. Això crea el branch
## gh-pages al teu repositori de GitHub de manera que pkgdown el reconegui
## i el pugui fer servir més endavant.
pkgdown::deploy_to_branch() ## Llegeix l'AVÍS de dalt abans d'executar això!

## Per a més detalls sobre com desenvolupar paquets, consulta:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Passa al pas següent: actualitzar el codi del teu paquet abans d'un "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Aquesta plantilla s'ha creat amb https://lcolladotor.github.io/biocthis/
