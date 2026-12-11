## Hast du den vorherigen Schritt verpasst? Den über das Einrichten von Git und
## GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ******************************************************************
## Richte die Kerndateien deines Bioconductor-freundlichen Pakets ein
## ******************************************************************

## Ausführliche Erklärung jedes Schritts in diesem Skript (auf Englisch) unter
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Bearbeite die DESCRIPTION-Datei deines Pakets
## Details findest du unter https://r-pkgs.org/description.html
## sowie unter http://contributions.bioconductor.org/description.html

## Ein Beispiel findest du unter
## https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION

## Du solltest mindestens die Version auf 0.99.0 (oder niedriger) ändern, da das
## die Versionsnummer ist, die du bei Bioconductor verwenden musst.

## Außerdem solltest du das Feld biocViews hinzufügen, zum Beispiel:
## biocViews: Software

## Viele Bioconductor-Pakete verwenden die folgende Lizenz:
## license: Artistic-2.0

## Eventuell möchtest du auch das Feld Date hinzufügen, das beim Erstellen der
## Zitierinformationen des Pakets verwendet wird. Verwende das Format
## JJJJ-MM-TT. Zum Beispiel:
## Date: 2020-04-29

## Diese Funktion setzt all diese Standardwerte für dich
biocthis::use_bioc_description()
## Einige Teile musst du aber trotzdem noch von Hand bearbeiten
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Erstelle deine README.Rmd-Datei
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Passe sie nach Bedarf an. Eventuell möchtest du dein Paket auch mit
## devtools::build() oder mit dem Tastenkürzel von RStudio installieren:
## macOS: command + shift + B
## Windows: control + shift + B

## Klicke in deiner README.Rmd-Datei auf den Knopf `knit`, um die
## README.md-Datei zu erstellen.

## Füge eine NEWS.md-Datei hinzu
## Unter http://bioconductor.org/developers/package-guidelines/#news findest du
## mehr Details zu NEWS-Dateien bei Bioconductor.
biocthis::use_bioc_news_md()

## Füge Informationen für Nutzer*innen und Mitwirkende hinzu
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Füge Badges zu deiner README.Rmd-Datei hinzu
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## HINWEIS: Wenn dein Bioconductor-Paket ein Experiment-, Annotations- oder
## Workflow-Paket ist, musst du das erzeugte Badge anpassen!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Aktiviere Tests
usethis::use_testthat()
usethis::use_test("example_test") ## Du brauchst mindestens einen Test, um covr auszuführen
usethis::use_coverage()

## Knitte deine README.Rmd-Datei erneut, um deine README.md-Datei zu aktualisieren
devtools::build_readme()

## Füge eine Vorlage für eine Vignette hinzu. Ihr Titel ist auf Englisch, da die
## Dokumentation von Bioconductor-Paketen auf Englisch ist.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Wenn dein Paket Daten enthalten soll, lies zuerst die Bioconductor-Richtlinien
## unter https://contributions.bioconductor.org/data.html. Erstelle dann ein
## Skript in inst/scripts/, das dokumentiert, wie du deine Daten erzeugt hast,
## und das am Ende die Daten in data/ speichert, ohne LazyData: true in deiner
## DESCRIPTION-Datei zu setzen:
# biocthis::use_bioc_data_raw("my_data")

## Füge einen Bioconductor-freundlichen GitHub Actions-workflow hinzu, um dein
## Paket zu prüfen. Damit werden die Schritte für pkgdown und testthat
## aktiviert, die zum Rest dieses Skripts passen.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Du musst https://github.com/{{github_spec_lowercase}}/settings/actions
## aufrufen und Folgendes aktivieren:
## > Workflow permissions > Read and write permissions
## Klicke dann auf "Save", bevor du mit den Anweisungen in diesem Skript
## weitermachst.

## Auch wenn biocthis::use_bioc_github_action() Argumente für all diese Optionen
## hat, kannst du, falls du sie nicht verwendet hast und:
## * dein Paket keine testthat-Tests hat, Folgendes verwenden:
##   has_testthat = 'false'
## * du den Schritt für covr nicht ausführen willst, Folgendes verwenden:
##   run_covr = 'false'
## * du pkgdown nicht verwenden willst, Folgendes verwenden:
##   run_pkgdown = 'false'
## * du kein Docker-Image bauen willst, Folgendes verwenden:
##   run_docker = 'false'
## * du nur auf einigen Betriebssystemen testen willst, check_os anpassen, z. B.:
##   check_os = 'linux' (der Standard ist 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Richte deine globale git-Konfiguration ein
usethis::edit_git_config()
## Verwende die Angaben, die zu deinem GitHub-Konto passen
## Beispielinhalt (Einrückung mit 4 Leerzeichen):
# [user]
#     name = Dein Vollständiger Name
#     email = deine.email@irgendwo.de
#

## Richte deine css-Datei für pkgdown ein
biocthis::use_bioc_pkgdown_css()

## Installiere dein Paket lokal, bevor du die Dokumentations-Website erstellst
devtools::install()

## ************************* WARNUNG ANFANG ********************************
## WARNUNG: Mach einen git commit, bevor du die nächste Funktion ausführst!
## Sonst kannst du deine Arbeit verlieren!!!
## ************************* WARNUNG ENDE **********************************
##
## Führe das Deployment mit pkgdown mindestens einmal lokal aus, damit die
## automatischen Aktualisierungen über GitHub Actions funktionieren. Dadurch
## wird der branch gh-pages in deinem GitHub-Repository so angelegt, dass
## pkgdown ihn erkennt und später verwenden kann.
pkgdown::deploy_to_branch() ## Beachte die WARNUNG oben, bevor du das ausführst!

## Mehr Details zur Paketentwicklung findest du unter:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Weiter zum nächsten Schritt: den Code deines Pakets vor einem "git commit"
## aktualisieren
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Diese Vorlage wurde mit https://lcolladotor.github.io/biocthis/ erstellt
