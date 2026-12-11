## Heb je de vorige stap gemist? Die over het instellen van Git en GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ****************************************************************
## Stel de kernbestanden van je Bioconductor-vriendelijke pakket in
## ****************************************************************

## Voor een gedetailleerde uitleg van elke stap in dit script (in het Engels), zie
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Bewerk het DESCRIPTION-bestand van je pakket
## Zie https://r-pkgs.org/description.html voor details
## en ook http://contributions.bioconductor.org/description.html

## Zie https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## voor een voorbeeld.

## Je wilt in elk geval de versie veranderen in 0.99.0 (of lager), want dat is
## het versienummer dat je bij Bioconductor moet gebruiken.

## Je wilt ook het veld biocViews toevoegen, bijvoorbeeld:
## biocViews: Software

## Veel Bioconductor-pakketten gebruiken de volgende licentie:
## license: Artistic-2.0

## Misschien wil je ook het veld Date toevoegen, dat wordt gebruikt bij het
## maken van de citatie-informatie van het pakket. Gebruik de notatie
## JJJJ-MM-DD. Bijvoorbeeld:
## Date: 2020-04-29

## Deze functie stelt al deze standaardwaarden voor je in
biocthis::use_bioc_description()
## Toch moet je sommige delen nog met de hand bewerken
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Maak je README.Rmd-bestand
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Pas het naar behoefte aan. Misschien wil je je pakket ook installeren met
## devtools::build() of met de sneltoets van RStudio:
## macOS: command + shift + B
## Windows: control + shift + B

## Klik op de knop `knit` in je README.Rmd-bestand om het README.md-bestand te
## maken.

## Voeg een NEWS.md-bestand toe
## Zie http://bioconductor.org/developers/package-guidelines/#news voor meer
## details over NEWS-bestanden bij Bioconductor.
biocthis::use_bioc_news_md()

## Voeg informatie toe voor gebruikers en bijdragers
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Voeg badges toe aan je README.Rmd-bestand
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## LET OP: als je Bioconductor-pakket een experiment-, annotatie- of
## workflow-pakket is, moet je de badge die eruit komt aanpassen!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Zet het gebruik van tests aan
usethis::use_testthat()
usethis::use_test("example_test") ## Je hebt minstens één test nodig om covr uit te voeren
usethis::use_coverage()

## Knit je README.Rmd-bestand opnieuw om je README.md-bestand bij te werken
devtools::build_readme()

## Voeg een sjabloon voor een vignette toe. De titel is in het Engels, omdat de
## documentatie van Bioconductor-pakketten in het Engels is.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Als je pakket data gaat bevatten, bekijk dan eerst de richtlijnen van
## Bioconductor op https://contributions.bioconductor.org/data.html. Maak daarna
## een script in inst/scripts/ om vast te leggen hoe je je data hebt gemaakt,
## dat eindigt met het opslaan ervan in data/ zonder LazyData: true in te
## stellen in je DESCRIPTION-bestand:
# biocthis::use_bioc_data_raw("my_data")

## Voeg een Bioconductor-vriendelijke GitHub Actions-workflow toe om je pakket
## te controleren. Dit zet de stappen voor pkgdown en testthat aan die passen
## bij de rest van dit script.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Je moet naar https://github.com/{{github_spec_lowercase}}/settings/actions
## gaan en het volgende aanzetten:
## > Workflow permissions > Read and write permissions
## Klik daarna op "Save" voordat je verdergaat met de instructies in dit script.

## Hoewel biocthis::use_bioc_github_action() argumenten heeft voor al deze
## opties, kun je, als je ze niet hebt gebruikt en:
## * je pakket geen testthat-tests heeft, gebruiken: has_testthat = 'false'
## * je de stap van covr niet wilt uitvoeren, gebruiken: run_covr = 'false'
## * je pkgdown niet wilt gebruiken, gebruiken: run_pkgdown = 'false'
## * je geen docker-image wilt bouwen, gebruiken: run_docker = 'false'
## * je alleen op sommige besturingssystemen wilt testen, check_os aanpassen,
##   bijvoorbeeld: check_os = 'linux' (de standaard is 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Stel je globale git-configuratie in
usethis::edit_git_config()
## Gebruik de gegevens die bij je GitHub-account horen
## Voorbeeldinhoud (inspringing van 4 spaties):
# [user]
#     name = Jouw Volledige Naam
#     email = jouw.email@ergens.com
#

## Stel je css-bestand voor pkgdown in
biocthis::use_bioc_pkgdown_css()

## Installeer je pakket lokaal voordat je de documentatiewebsite bouwt
devtools::install()

## ************************* BEGIN WAARSCHUWING *****************************
## WAARSCHUWING: doe een git commit voordat je de volgende functie uitvoert!
## Anders kun je je werk kwijtraken!!!
## ************************* EINDE WAARSCHUWING *****************************
##
## Deploy minstens één keer lokaal met pkgdown, zodat de automatische updates
## vanuit GitHub Actions werken. Dit maakt de branch gh-pages aan in je
## GitHub-repository op zo'n manier dat pkgdown die herkent en later kan
## gebruiken.
pkgdown::deploy_to_branch() ## Lees de WAARSCHUWING hierboven voordat je dit uitvoert!

## Voor meer details over het ontwikkelen van pakketten, zie:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Ga naar de volgende stap: de code van je pakket bijwerken voor een "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Dit sjabloon is gemaakt met https://lcolladotor.github.io/biocthis/
