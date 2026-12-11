## Jäikö edellinen vaihe väliin? Se, jossa määrität Gitin ja GitHubin
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## **********************************************************
## Määritä Bioconductor-yhteensopivan pakettisi ydintiedostot
## **********************************************************

## Yksityiskohtainen selitys tämän skriptin jokaisesta vaiheesta (englanniksi):
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Muokkaa pakettisi DESCRIPTION-tiedostoa
## Katso lisätietoja osoitteesta https://r-pkgs.org/description.html
## sekä osoitteesta http://contributions.bioconductor.org/description.html

## Esimerkki löytyy osoitteesta
## https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION

## Ainakin versio kannattaa muuttaa arvoon 0.99.0 (tai pienempään), sillä sitä
## versionumeroa sinun täytyy käyttää Bioconductorissa.

## Kannattaa myös lisätä biocViews-kenttä, esimerkiksi:
## biocViews: Software

## Monet Bioconductor-paketit käyttävät seuraavaa lisenssiä:
## license: Artistic-2.0

## Voit myös lisätä Date-kentän, jota käytetään paketin viittaustietojen
## luomisessa. Käytä muotoa VVVV-KK-PP. Esimerkiksi:
## Date: 2020-04-29

## Tämä funktio asettaa kaikki nämä oletusarvot puolestasi
biocthis::use_bioc_description()
## Joitakin osia sinun täytyy kuitenkin vielä muokata käsin
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Luo README.Rmd-tiedostosi
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Muokkaa sitä tarpeen mukaan. Voit myös asentaa pakettisi käyttämällä
## devtools::build()-funktiota tai RStudion pikanäppäintä:
## macOS: command + shift + B
## Windows: control + shift + B

## Napsauta README.Rmd-tiedostosi `knit`-painiketta luodaksesi
## README.md-tiedoston.

## Lisää NEWS.md-tiedosto
## Katso lisätietoja Bioconductorin NEWS-tiedostoista osoitteesta
## http://bioconductor.org/developers/package-guidelines/#news
biocthis::use_bioc_news_md()

## Lisää tietoja käyttäjille ja projektiin osallistuville
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Lisää merkkejä (badges) README.Rmd-tiedostoosi
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## HUOM: jos Bioconductor-pakettisi on koeaineisto-, annotaatio- tai
## workflow-paketti, sinun täytyy muokata syntyvää merkkiä!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Ota testit käyttöön
usethis::use_testthat()
usethis::use_test("example_test") ## covr vaatii vähintään yhden testin
usethis::use_coverage()

## Tee README.Rmd-tiedostollesi knit uudelleen, jotta README.md päivittyy
devtools::build_readme()

## Lisää vignette-mallipohja. Sen otsikko on englanniksi, koska
## Bioconductor-pakettien dokumentaatio on englanniksi.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Jos pakettisi sisältää dataa, tutustu ensin Bioconductorin ohjeisiin
## osoitteessa https://contributions.bioconductor.org/data.html. Luo sitten
## kansioon inst/scripts/ skripti, joka dokumentoi, miten loit datasi, ja joka
## lopuksi tallentaa sen kansioon data/ asettamatta DESCRIPTION-tiedostoosi
## LazyData: true:
# biocthis::use_bioc_data_raw("my_data")

## Lisää Bioconductor-yhteensopiva GitHub Actions -workflow pakettisi
## tarkistamiseen. Tämä ottaa käyttöön pkgdown- ja testthat-vaiheet, jotka
## vastaavat tämän skriptin muita vaiheita.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Sinun täytyy mennä osoitteeseen https://github.com/{{github_spec_lowercase}}/settings/actions
## ja ottaa käyttöön:
## > Workflow permissions > Read and write permissions
## Napsauta sitten "Save", ennen kuin jatkat tämän skriptin ohjeiden kanssa.

## Vaikka biocthis::use_bioc_github_action()-funktiolla on argumentit kaikille
## näille asetuksille, jos et käyttänyt niitä ja:
## * paketissasi ei ole testthat-testejä, käytä: has_testthat = 'false'
## * et halua ajaa covr-vaihetta, käytä: run_covr = 'false'
## * et halua käyttää pkgdownia, käytä: run_pkgdown = 'false'
## * et halua rakentaa docker-imagea, käytä: run_docker = 'false'
## * haluat testata vain joillakin käyttöjärjestelmillä, muokkaa check_os-arvoa,
##   esimerkiksi: check_os = 'linux' (oletus on 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Määritä gitin globaalit asetukset
usethis::edit_git_config()
## Käytä tietoja, jotka vastaavat GitHub-tiliäsi
## Esimerkkisisältö (4 välilyönnin sisennys):
# [user]
#     name = Koko Nimesi
#     email = sinun.sahkopostisi@jossakin.com
#

## Määritä pkgdownin css-tiedostosi
biocthis::use_bioc_pkgdown_css()

## Asenna pakettisi paikallisesti ennen dokumentaatiosivuston rakentamista
devtools::install()

## ************************* VAROITUS ALKAA *********************************
## VAROITUS: tee git commit ennen kuin ajat seuraavan funktion!
## Muuten voit menettää työsi!!!
## ************************* VAROITUS PÄÄTTYY *******************************
##
## Julkaise (deploy) pkgdownilla vähintään kerran paikallisesti, jotta GitHub
## Actionsin automaattiset päivitykset toimivat. Tämä luo GitHub-repositorioosi
## gh-pages-branchin niin, että pkgdown tunnistaa sen ja voi käyttää sitä
## myöhemmin.
pkgdown::deploy_to_branch() ## Lue yllä oleva VAROITUS ennen kuin ajat tämän!

## Lisätietoja pakettien kehittämisestä:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Siirry seuraavaan vaiheeseen: pakettisi koodin päivittäminen ennen
## "git commit" -komentoa
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Tämä mallipohja on tehty käyttäen https://lcolladotor.github.io/biocthis/
