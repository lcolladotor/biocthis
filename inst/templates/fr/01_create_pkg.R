## ********************
## Créer le package R
## ********************

## Pour une explication détaillée de chaque étape de ce script (en anglais), consultez
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Pour commencer, installez R depuis https://cran.r-project.org/
## et RStudio Desktop depuis https://posit.co/download/rstudio-desktop/
## Les deux sont gratuits.

## Ensuite, ouvrez RStudio, car le code que vous allez exécuter fonctionne mieux
## dans RStudio, qui est interactif.

## Ensuite, vous devrez peut-être installer plusieurs packages R, ce que vous
## pouvez faire avec le code suivant, qui installe seulement ceux qui vous manquent :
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
## BiocManager installe des packages de CRAN et de Bioconductor. Pour vérifier
## que les packages que vous aviez déjà sont à jour, utilisez :
BiocManager::valid()
## Si vous voulez la version de développement de biocthis depuis GitHub
# BiocManager::install("lcolladotor/biocthis")

## Voici un résumé très rapide de l'utilité de ces packages :
## * available : pour vérifier le nom de votre package
## * BiocCheck : pour vérifier que votre package suit les directives de Bioconductor
## * BiocManager : pour installer des packages Bioconductor
## * BiocStyle : pour mettre en forme votre vignette et créer des liens vers
##   d'autres packages
## * devtools : pour développer des packages R
## * knitr : pour créer votre vignette
## * pkgdown : pour créer de beaux sites web de documentation
## * RefManageR : pour citer d'autres packages dans la vignette de votre package
## * rmarkdown : pour créer le README.md et traiter votre vignette
## * rstudioapi : pour naviguer entre les fichiers dans RStudio
## * sessioninfo : pour obtenir des informations détaillées sur votre session R,
##   utiles pour vous et pour vos utilisateurs
## * usethis : pour créer des modèles qui vont accélérer le travail sur votre
##   package R


## Les noms de packages doivent respecter certaines règles. Vous pouvez aussi utiliser :
available::available("{{Package}}")
## pour vérifier que le nom de votre package n'est pas déjà pris et qu'il n'a
## pas un sens que vous ne connaissez peut-être pas.

usethis::create_package("{{Package}}")
## Cela ouvre une nouvelle fenêtre dans RStudio

## Remarque : si vous créez souvent des packages, consultez l'aide de
## usethis::use_description() pour savoir comment définir par défaut certaines
## de vos informations d'auteur dans R.

## Ajoutez les fichiers de développement de package de biocthis. Ces scripts
## sont aussi disponibles dans d'autres langues, comme l'anglais (en), avec le
## code ci-dessous. Consultez ?biocthis::use_bioc_pkg_templates pour voir
## toutes les langues.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Passez à l'étape suivante : configurer Git et GitHub pour votre package
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Ce modèle a été créé avec https://lcolladotor.github.io/biocthis/
