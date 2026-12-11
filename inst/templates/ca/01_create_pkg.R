## ******************
## Crea el paquet d'R
## ******************

## Per a una explicació detallada de cada pas d'aquest script (en anglès), consulta
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Per començar, instal·la R des de https://cran.r-project.org/
## i RStudio Desktop des de https://posit.co/download/rstudio-desktop/
## Tots dos són gratuïts.

## Després, obre RStudio, ja que el codi que executaràs funciona millor
## dins d'RStudio perquè és interactiu.

## A continuació, potser hauràs d'instal·lar diversos paquets d'R, cosa que pots
## fer amb el codi següent, que només instal·la els que encara no tens:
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
## BiocManager instal·la paquets tant de CRAN com de Bioconductor. Per comprovar
## si els paquets que ja tenies estan actualitzats, fes servir:
BiocManager::valid()
## Si vols la versió de desenvolupament de biocthis des de GitHub
# BiocManager::install("lcolladotor/biocthis")

## Aquí tens un resum molt breu de per a què serveixen aquests paquets:
## * available: per comprovar el nom del teu paquet
## * BiocCheck: per comprovar que el teu paquet segueix les directrius de
##   Bioconductor
## * BiocManager: per instal·lar paquets de Bioconductor
## * BiocStyle: per donar estil a la teva vinyeta i enllaçar a altres paquets
## * devtools: per desenvolupar paquets d'R
## * knitr: per crear la teva vinyeta
## * pkgdown: per crear llocs web de documentació molt bonics
## * RefManageR: per citar altres paquets a la vinyeta del teu paquet
## * rmarkdown: per crear el README.md i processar la teva vinyeta
## * rstudioapi: per navegar entre fitxers a RStudio
## * sessioninfo: per obtenir informació detallada de la teva sessió d'R, útil
##   per a tu i per als teus usuaris
## * usethis: per crear plantilles que donaran un gran impuls a la feina en el
##   teu paquet d'R


## Els noms dels paquets han de seguir certes regles. També pots fer servir:
available::available("{{Package}}")
## per comprovar que ningú més fa servir el nom del teu paquet i que no
## té un significat que potser no coneixes.

usethis::create_package("{{Package}}")
## Això obre una finestra nova a RStudio

## Nota: si crees paquets sovint, consulta l'ajuda de
## usethis::use_description() per saber com configurar per defecte a R algunes
## de les teves dades d'autor(a).

## Afegeix els fitxers per desenvolupar el teu paquet amb biocthis. Aquests
## scripts també estan disponibles en altres idiomes, com ara l'anglès (en), amb
## el codi de sota. Consulta ?biocthis::use_bioc_pkg_templates per veure tots
## els idiomes.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Passa al pas següent: configurar Git i GitHub per al teu paquet
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Aquesta plantilla s'ha creat amb https://lcolladotor.github.io/biocthis/
