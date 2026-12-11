## Praleidote ankstesnį žingsnį? Tą, kuriame nustatote Git ir GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## *****************************************************
## Pagrindinių jūsų Bioconductor paketo failų nustatymas
## *****************************************************

## Išsamų kiekvieno šio skripto žingsnio paaiškinimą (anglų kalba) rasite
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Redaguokite savo paketo DESCRIPTION failą
## Daugiau informacijos rasite https://r-pkgs.org/description.html
## ir http://contributions.bioconductor.org/description.html

## Pavyzdį rasite
## https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION

## Bent jau turėsite pakeisti versiją į 0.99.0 (arba žemesnę), nes būtent tokį
## versijos numerį turėsite naudoti su Bioconductor.

## Taip pat turėsite pridėti biocViews lauką, pavyzdžiui:
## biocViews: Software

## Daugelis Bioconductor paketų naudoja šią licenciją:
## license: Artistic-2.0

## Galbūt taip pat norėsite pridėti Date lauką, kuris naudojamas kuriant
## paketo citavimo informaciją. Naudokite formatą MMMM-MM-DD. Pavyzdžiui:
## Date: 2020-04-29

## Ši funkcija nustato visas šias numatytąsias reikšmes už jus
biocthis::use_bioc_description()
## Tačiau kai kurias dalis vis tiek turėsite redaguoti rankiniu būdu
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Sukurkite savo README.Rmd failą
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Redaguokite pagal poreikį. Galbūt taip pat norėsite įdiegti savo paketą
## naudodami devtools::build() arba RStudio spartųjį klavišą:
## macOS: command + shift + B
## Windows: control + shift + B

## Spustelėkite mygtuką `knit` savo README.Rmd faile, kad sukurtumėte
## README.md failą.

## Pridėkite NEWS.md failą
## Daugiau apie Bioconductor NEWS failus rasite
## http://bioconductor.org/developers/package-guidelines/#news
biocthis::use_bioc_news_md()

## Pridėkite informaciją naudotojams ir prie projekto prisidedantiems žmonėms
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Pridėkite ženkliukus (badges) į README.Rmd failą
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## PASTABA: jei jūsų Bioconductor paketas yra eksperimentinių duomenų,
## anotacijų arba workflow paketas, turėsite redaguoti gautus ženkliukus!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Įjunkite testus
usethis::use_testthat()
usethis::use_test("example_test") ## covr paleisti reikia bent vieno testo
usethis::use_coverage()

## Iš naujo atlikite README.Rmd knit, kad atnaujintumėte README.md failą
devtools::build_readme()

## Pridėkite vinjetės (vignette) šabloną. Jos pavadinimas yra anglų kalba, nes
## Bioconductor paketų dokumentacija rašoma anglų kalba.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Jei jūsų pakete bus duomenų, pirmiausia peržiūrėkite Bioconductor gaires
## adresu https://contributions.bioconductor.org/data.html. Tada sukurkite
## skriptą inst/scripts/ kataloge, aprašantį, kaip sukūrėte savo duomenis,
## kuris pabaigoje juos išsaugo data/ kataloge, nenustatant LazyData: true
## jūsų DESCRIPTION faile:
# biocthis::use_bioc_data_raw("my_data")

## Pridėkite su Bioconductor suderinamą GitHub Actions workflow paketui
## tikrinti. Tai įjungia pkgdown ir testthat žingsnius, atitinkančius likusią
## šio skripto dalį.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Turėsite nueiti į
## https://github.com/{{github_spec_lowercase}}/settings/actions
## ir įjungti:
## > Workflow permissions > Read and write permissions
## Tada spustelėkite "Save", prieš tęsdami šio skripto instrukcijas.

## Nors biocthis::use_bioc_github_action() turi argumentus visoms šioms
## parinktims, jei jų nenurodėte ir:
## * jūsų paketas neturi testthat testų, naudokite: has_testthat = 'false'
## * nenorite vykdyti covr žingsnio, naudokite: run_covr = 'false'
## * nenorite naudoti pkgdown, naudokite: run_pkgdown = 'false'
## * nenorite kurti docker atvaizdo, naudokite: run_docker = 'false'
## * norite testuoti tik kai kuriose operacinėse sistemose, redaguokite
##   check_os, pvz.: check_os = 'linux' (numatytoji reikšmė yra
##   'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Nustatykite savo globalią git konfigūraciją
usethis::edit_git_config()
## Naudokite informaciją, atitinkančią jūsų GitHub paskyrą
## Turinio pavyzdys (4 tarpų įtrauka):
# [user]
#     name = Jūsų Vardas Pavardė
#     email = jusu.pastas@kazkur.lt
#

## Nustatykite pkgdown css failą
biocthis::use_bioc_pkgdown_css()

## Prieš kurdami dokumentacijos svetainę, įdiekite savo paketą lokaliai
devtools::install()

## ************************* ĮSPĖJIMO PRADŽIA *********************************
## ĮSPĖJIMAS: prieš paleisdami kitą funkciją, padarykite git commit!
## Kitaip galite prarasti savo darbą!!!
## ************************* ĮSPĖJIMO PABAIGA *********************************
##
## Bent kartą lokaliai paskelbkite (deploy) su pkgdown, kad veiktų automatiniai
## atnaujinimai iš GitHub Actions. Tai sukuria gh-pages branch'ą jūsų GitHub
## saugykloje taip, kad pkgdown jį atpažintų ir galėtų vėliau naudoti.
pkgdown::deploy_to_branch() ## Prieš paleisdami perskaitykite ĮSPĖJIMĄ aukščiau!

## Daugiau apie paketų kūrimą skaitykite:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Pereikite prie kito žingsnio: paketo kodo atnaujinimo prieš "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Šis šablonas sukurtas naudojant https://lcolladotor.github.io/biocthis/
