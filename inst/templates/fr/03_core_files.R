## Vous avez manqué l'étape précédente ? Celle où vous configurez Git et GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ****************************************************************
## Configurer les fichiers principaux de votre package Bioconductor
## ****************************************************************

## Pour une explication détaillée de chaque étape de ce script (en anglais), consultez
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Modifiez le fichier DESCRIPTION de votre package
## Consultez https://r-pkgs.org/description.html pour plus de détails
## ainsi que http://contributions.bioconductor.org/description.html

## Consultez https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## pour un exemple.

## Vous voudrez au moins changer la version en 0.99.0 (ou moins), car c'est
## le numéro de version que vous devrez utiliser avec Bioconductor.

## Vous voudrez aussi ajouter le champ biocViews, par exemple :
## biocViews: Software

## De nombreux packages Bioconductor utilisent la licence suivante :
## license: Artistic-2.0

## Vous voudrez peut-être aussi ajouter le champ Date, qui est utilisé pour
## créer les informations de citation du package. Utilisez le format AAAA-MM-JJ.
## Par exemple :
## Date: 2020-04-29

## Cette fonction définit toutes ces valeurs pour vous
biocthis::use_bioc_description()
## Cependant, vous devez encore modifier certaines parties à la main
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Créez votre fichier README.Rmd
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Modifiez-le comme il convient. Vous voudrez peut-être aussi installer votre
## package avec devtools::build() ou avec le raccourci clavier de RStudio :
## macOS : command + shift + B
## Windows : control + shift + B

## Cliquez sur le bouton `knit` de votre fichier README.Rmd pour créer le
## fichier README.md.

## Ajoutez un fichier NEWS.md
## Consultez http://bioconductor.org/developers/package-guidelines/#news pour
## plus de détails sur les fichiers NEWS de Bioconductor.
biocthis::use_bioc_news_md()

## Ajoutez des informations pour les utilisateurs et les contributeurs
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Ajoutez des badges à votre fichier README.Rmd
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## REMARQUE : si votre package Bioconductor est un package de données
## expérimentales, d'annotation ou un workflow, vous devrez modifier les badges !
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Activez les tests
usethis::use_testthat()
usethis::use_test("example_test") ## Vous avez besoin d'au moins un test pour exécuter covr
usethis::use_coverage()

## Refaites le knit de votre README.Rmd pour mettre à jour votre fichier README.md
devtools::build_readme()

## Ajoutez un modèle de vignette. Son titre est en anglais, car la
## documentation des packages Bioconductor est en anglais.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Si votre package va inclure des données, consultez d'abord les directives de
## Bioconductor sur https://contributions.bioconductor.org/data.html. Créez
## ensuite un script dans inst/scripts/ pour documenter comment vous avez créé
## vos données, qui se termine en les enregistrant dans data/ sans définir
## LazyData: true dans votre fichier DESCRIPTION :
# biocthis::use_bioc_data_raw("my_data")

## Ajoutez un workflow GitHub Actions compatible avec Bioconductor pour vérifier
## votre package. Cela active les étapes pkgdown et testthat qui correspondent
## au reste de ce script.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Vous devrez aller sur https://github.com/{{github_spec_lowercase}}/settings/actions
## et activer :
## > Workflow permissions > Read and write permissions
## Cliquez ensuite sur "Save" avant de continuer avec les instructions de ce script.

## Bien que biocthis::use_bioc_github_action() ait des arguments pour toutes ces
## options, si vous ne les avez pas utilisés et :
## * votre package n'a pas de tests testthat, utilisez : has_testthat = 'false'
## * vous ne voulez pas exécuter l'étape covr, utilisez : run_covr = 'false'
## * vous ne voulez pas utiliser pkgdown, utilisez : run_pkgdown = 'false'
## * vous ne voulez pas construire d'image docker, utilisez : run_docker = 'false'
## * vous voulez tester seulement sur certains systèmes d'exploitation, modifiez
##   check_os, par exemple : check_os = 'linux' (la valeur par défaut est
##   'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Configurez votre fichier de configuration global de git
usethis::edit_git_config()
## Utilisez les informations qui correspondent à votre compte GitHub
## Exemple de contenu (indentation de 4 espaces) :
# [user]
#     name = Votre Nom Complet
#     email = votre.email@quelque.part.com
#

## Configurez votre fichier css pour pkgdown
biocthis::use_bioc_pkgdown_css()

## Installez votre package localement avant de construire le site web de documentation
devtools::install()

## ************************* DÉBUT DE L'AVERTISSEMENT *************************
## AVERTISSEMENT : faites un git commit avant d'exécuter la fonction suivante !
## Sinon, vous pouvez perdre votre travail !!!
## ************************* FIN DE L'AVERTISSEMENT ***************************
##
## Déployez avec pkgdown au moins une fois localement pour que les mises à jour
## automatiques depuis GitHub Actions fonctionnent. Cela crée le branch gh-pages
## dans votre dépôt GitHub de façon à ce que pkgdown le reconnaisse et puisse
## l'utiliser plus tard.
pkgdown::deploy_to_branch() ## Lisez l'AVERTISSEMENT ci-dessus avant d'exécuter ceci !

## Pour plus de détails sur le développement de packages, consultez :
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Passez à l'étape suivante : mettre à jour le code de votre package avant un "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Ce modèle a été créé avec https://lcolladotor.github.io/biocthis/
