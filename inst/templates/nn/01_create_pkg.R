## ************
## Lag R-pakken
## ************

## For ei detaljert forklaring av kvart steg i dette skriptet (på engelsk), sjå
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## For å kome i gang, installer R frå https://cran.r-project.org/
## og RStudio Desktop frå https://posit.co/download/rstudio-desktop/
## Begge er gratis.

## Start så RStudio, sidan koden du skal køyre, fungerer best inne i RStudio,
## der du kan arbeide interaktivt.

## Deretter må du kanskje installere fleire R-pakkar. Det kan du gjere med
## koden nedanfor, som berre installerer dei du ikkje har enno:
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
## BiocManager installerer pakkar frå både CRAN og Bioconductor. For å sjekke
## om pakkane du allereie hadde, er oppdaterte, bruk:
BiocManager::valid()
## Om du vil ha utviklingsversjonen av biocthis frå GitHub
# BiocManager::install("lcolladotor/biocthis")

## Her er eit svært kort samandrag av kva desse pakkane er nyttige til:
## * available: for å sjekke namnet på pakken din
## * BiocCheck: for å sjekke at pakken din følgjer retningslinjene til
##   Bioconductor
## * BiocManager: for å installere Bioconductor-pakkar
## * BiocStyle: for å gje vignetten din stil og lenkje til andre pakkar
## * devtools: for å utvikle R-pakkar
## * knitr: for å lage vignetten din
## * pkgdown: for å lage fine nettstader med dokumentasjon
## * RefManageR: for å sitere andre pakkar i vignetten til pakken din
## * rmarkdown: for å lage README.md og prosessere vignetten din
## * rstudioapi: for å navigere mellom filer i RStudio
## * sessioninfo: for detaljert informasjon om R-økta di, nyttig for deg og
##   brukarane dine
## * usethis: for å lage malar som gjev arbeidet med R-pakken din ein god
##   start


## Pakkenamn må følgje visse reglar. Du kan òg bruke:
available::available("{{Package}}")
## for å sjekke at ingen andre brukar namnet på pakken din, og at det ikkje
## har ei tyding du kanskje ikkje kjenner til.

usethis::create_package("{{Package}}")
## Dette opnar eit nytt vindauge i RStudio

## Merk: Om du lagar pakkar ofte, sjå hjelpesida for
## usethis::use_description() for å lære korleis du set nokre av
## forfattaropplysningane dine som standard i R.

## Legg til filene for pakkeutvikling frå biocthis. Desse skripta finst òg
## på andre språk, til dømes engelsk (en), med koden nedanfor.
## Sjå ?biocthis::use_bioc_pkg_templates for alle språka.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Gå vidare til neste steg: set opp Git og GitHub for pakken din
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Denne malen vart laga med https://lcolladotor.github.io/biocthis/
