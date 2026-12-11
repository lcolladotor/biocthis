## Jäikö edellinen vaihe väliin? Se, jossa määrität R-pakettisi
## ydintiedostot.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## **************************************
## Päivitä pakettisi koodi ennen commitia
## **************************************

## Yksityiskohtainen selitys tämän skriptin jokaisesta vaiheesta (englanniksi):
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Muotoile pakettisi koodi automaattisesti uudelleen Bioconductor-yhteensopivaan
## muotoon
## Huomaa, että voit käyttää tätä funktiota yhdessä RStudion "Reformat code"
## -painikkeen kanssa, joka löytyy taikasauvan pudotusvalikosta. Pikanäppäin on
## macOS: shift + command + A
## Windows: shift + control + A
styler::style_pkg(transformers = biocthis::bioc_style())
styler::style_dir(usethis::proj_path("dev"), transformers = biocthis::bioc_style())
styler::style_dir(
    usethis::proj_path("vignettes"),
    transformers = biocthis::bioc_style(),
    filetype = "Rmd"
)
styler::style_file(usethis::proj_path("README.Rmd"), transformers = biocthis::bioc_style())

## Luo dokumentaatiotiedostot uudelleen
devtools::document()

## Saatat myös joutua päivittämään README.md-tiedoston renderöimällä
## README.Rmd-tiedoston uudelleen.
devtools::build_readme()

## Uuden Bioconductor-julkaisun jälkeen (yleensä huhti- ja lokakuussa) tarkista,
## mitä sinun ehkä täytyy päivittää (yleensä ei mitään), osoitteesta
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Tämä mallipohja on tehty käyttäen https://lcolladotor.github.io/biocthis/
