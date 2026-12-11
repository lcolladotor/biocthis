## ********************
## Erstelle das R-Paket
## ********************

## Ausführliche Erklärung jedes Schritts in diesem Skript (auf Englisch) unter
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Installiere zu Beginn R von https://cran.r-project.org/
## und RStudio Desktop von https://posit.co/download/rstudio-desktop/
## Beide sind kostenlos.

## Öffne als Nächstes RStudio, denn der Code, den du ausführen wirst,
## funktioniert am besten in RStudio, weil es interaktiv ist.

## Danach musst du eventuell mehrere R-Pakete installieren. Das geht mit dem
## folgenden Code, der nur die Pakete installiert, die dir noch fehlen:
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
## BiocManager installiert Pakete sowohl von CRAN als auch von Bioconductor. Um
## zu prüfen, ob die Pakete, die du schon hattest, aktuell sind, verwende:
BiocManager::valid()
## Falls du die Entwicklungsversion von biocthis von GitHub möchtest
# BiocManager::install("lcolladotor/biocthis")

## Hier ist eine sehr kurze Zusammenfassung, wofür diese Pakete nützlich sind:
## * available: um den Namen deines Pakets zu prüfen
## * BiocCheck: um zu prüfen, ob dein Paket die Bioconductor-Richtlinien
##   einhält
## * BiocManager: um Bioconductor-Pakete zu installieren
## * BiocStyle: um deine Vignette zu gestalten und auf andere Pakete zu
##   verlinken
## * devtools: um R-Pakete zu entwickeln
## * knitr: um deine Vignette zu erstellen
## * pkgdown: um schöne Dokumentations-Websites zu erstellen
## * RefManageR: um andere Pakete in der Vignette deines Pakets zu zitieren
## * rmarkdown: um die README.md zu erstellen und deine Vignette zu verarbeiten
## * rstudioapi: um in RStudio zwischen Dateien zu navigieren
## * sessioninfo: für ausführliche Informationen über deine R-Sitzung, nützlich
##   für dich und deine Nutzer*innen
## * usethis: um Vorlagen zu erstellen, die deiner Arbeit an deinem R-Paket
##   einen kräftigen Schub geben


## Paketnamen müssen bestimmte Regeln einhalten. Du kannst auch Folgendes
## verwenden:
available::available("{{Package}}")
## um zu prüfen, ob der Name deines Pakets noch frei ist und ob er keine
## Bedeutung hat, die du vielleicht nicht kennst.

usethis::create_package("{{Package}}")
## Das öffnet ein neues Fenster in RStudio

## Hinweis: Wenn du oft Pakete erstellst, schau dir die Hilfe zu
## usethis::use_description() an, um zu erfahren, wie du einige deiner
## Autorenangaben in R als Standard festlegen kannst.

## Füge die Dateien zur Paketentwicklung von biocthis hinzu. Diese Skripte gibt
## es auch in anderen Sprachen, zum Beispiel Englisch (en), mit dem Code unten.
## Schau in ?biocthis::use_bioc_pkg_templates nach, um alle Sprachen zu sehen.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Weiter zum nächsten Schritt: Git und GitHub für dein Paket einrichten
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Diese Vorlage wurde mit https://lcolladotor.github.io/biocthis/ erstellt
