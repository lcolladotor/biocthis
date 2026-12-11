## *****************
## Maak het R-pakket
## *****************

## Voor een gedetailleerde uitleg van elke stap in dit script (in het Engels), zie
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Installeer om te beginnen R via https://cran.r-project.org/
## en RStudio Desktop via https://posit.co/download/rstudio-desktop/
## Beide zijn gratis.

## Open daarna RStudio, want de code die je gaat uitvoeren werkt het best
## in RStudio, omdat die interactief is.

## Vervolgens moet je misschien een aantal R-pakketten installeren. Dat kan met
## de volgende code, die alleen de pakketten installeert die je nog niet hebt:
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
## BiocManager installeert pakketten van zowel CRAN als Bioconductor. Om te
## controleren of de pakketten die je al had up-to-date zijn, gebruik je:
BiocManager::valid()
## Als je de ontwikkelversie van biocthis van GitHub wilt
# BiocManager::install("lcolladotor/biocthis")

## Hier is een heel korte samenvatting van waarvoor deze pakketten handig zijn:
## * available: om de naam van je pakket te controleren
## * BiocCheck: om te controleren of je pakket de richtlijnen van Bioconductor
##   volgt
## * BiocManager: om Bioconductor-pakketten te installeren
## * BiocStyle: om je vignette op te maken en naar andere pakketten te linken
## * devtools: om R-pakketten te ontwikkelen
## * knitr: om je vignette te maken
## * pkgdown: om mooie documentatiewebsites te maken
## * RefManageR: om andere pakketten te citeren in de vignette van je pakket
## * rmarkdown: om de README.md te maken en je vignette te verwerken
## * rstudioapi: om tussen bestanden te navigeren in RStudio
## * sessioninfo: voor gedetailleerde informatie over je R-sessie, handig voor
##   jou en je gebruikers
## * usethis: om sjablonen te maken die je werk aan je R-pakket een vliegende
##   start geven


## Pakketnamen moeten aan bepaalde regels voldoen. Je kunt ook gebruiken:
available::available("{{Package}}")
## om te controleren of de naam van je pakket nog niet in gebruik is en of die
## geen betekenis heeft die je misschien niet kent.

usethis::create_package("{{Package}}")
## Dit opent een nieuw venster in RStudio

## Let op: als je vaak pakketten maakt, bekijk dan de hulppagina van
## usethis::use_description() om te zien hoe je een aantal van je
## auteursgegevens standaard kunt instellen in R.

## Voeg de bestanden voor pakketontwikkeling van biocthis toe. Deze scripts zijn
## ook beschikbaar in andere talen, zoals Engels (en), met de code hieronder.
## Bekijk ?biocthis::use_bioc_pkg_templates voor alle talen.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Ga naar de volgende stap: Git en GitHub instellen voor je pakket
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Dit sjabloon is gemaakt met https://lcolladotor.github.io/biocthis/
