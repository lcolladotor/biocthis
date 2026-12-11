## *************
## Luo R-paketti
## *************

## Yksityiskohtainen selitys tämän skriptin jokaisesta vaiheesta (englanniksi):
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Aloita asentamalla R osoitteesta https://cran.r-project.org/
## ja RStudio Desktop osoitteesta https://posit.co/download/rstudio-desktop/
## Molemmat ovat ilmaisia.

## Avaa seuraavaksi RStudio, sillä ajettava koodi toimii parhaiten
## RStudiossa, joka on interaktiivinen.

## Seuraavaksi saatat joutua asentamaan useita R-paketteja. Voit tehdä sen
## seuraavalla koodilla, joka asentaa vain ne, joita sinulla ei vielä ole:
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
## BiocManager asentaa paketteja sekä CRANista että Bioconductorista. Voit
## tarkistaa, ovatko jo asentamasi paketit ajan tasalla, komennolla:
BiocManager::valid()
## Jos haluat biocthisin kehitysversion GitHubista
# BiocManager::install("lcolladotor/biocthis")

## Tässä on hyvin lyhyt yhteenveto siitä, mihin näitä paketteja tarvitaan:
## * available: pakettisi nimen tarkistamiseen
## * BiocCheck: sen tarkistamiseen, että pakettisi noudattaa Bioconductorin
##   ohjeita
## * BiocManager: Bioconductor-pakettien asentamiseen
## * BiocStyle: vignetten muotoiluun ja linkittämiseen muihin paketteihin
## * devtools: R-pakettien kehittämiseen
## * knitr: vignetten tekemiseen
## * pkgdown: hienojen dokumentaatiosivustojen luomiseen
## * RefManageR: muihin paketteihin viittaamiseen pakettisi vignettessä
## * rmarkdown: README.md-tiedoston tekemiseen ja vignetten käsittelyyn
## * rstudioapi: tiedostojen välillä liikkumiseen RStudiossa
## * sessioninfo: yksityiskohtaisiin tietoihin R-istunnostasi, mistä on hyötyä
##   sinulle ja käyttäjillesi
## * usethis: mallipohjien luomiseen, jotka antavat R-pakettityöllesi
##   vauhdikkaan alun


## Pakettien nimille on tiettyjä sääntöjä. Voit myös käyttää:
available::available("{{Package}}")
## tarkistaaksesi, ettei pakettisi nimi ole jo käytössä eikä sillä ole
## merkitystä, jota et ehkä tunne.

usethis::create_package("{{Package}}")
## Tämä avaa uuden ikkunan RStudiossa

## Huom: jos luot paketteja usein, katso funktion
## usethis::use_description() ohjeesta, miten voit asettaa joitakin
## tekijätietojasi oletusarvoiksi R:ssä.

## Lisää biocthisin pakettikehitystiedostot. Nämä skriptit ovat saatavilla
## myös muilla kielillä, kuten englanniksi (en), alla olevalla koodilla.
## Kaikki kielet löydät ohjeesta ?biocthis::use_bioc_pkg_templates.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Siirry seuraavaan vaiheeseen: Gitin ja GitHubin määrittäminen paketillesi
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Tämä mallipohja on tehty käyttäen https://lcolladotor.github.io/biocthis/
