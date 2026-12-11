## Hast du den vorherigen Schritt verpasst? Den über das Einrichten der
## Kerndateien deines R-Pakets.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## ****************************************************
## Aktualisiere den Code deines Pakets vor einem commit
## ****************************************************

## Ausführliche Erklärung jedes Schritts in diesem Skript (auf Englisch) unter
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Formatiere den Code deines Pakets automatisch in einen
## Bioconductor-freundlichen Stil um
## Du kannst diese Funktion mit dem Knopf "Reformat code" von RStudio im
## Dropdown-Menü des Zauberstabs kombinieren. Das Tastenkürzel ist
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

## Erzeuge die Dokumentationsdateien neu
devtools::document()

## Eventuell musst du auch die README.md aktualisieren, indem du die
## README.Rmd-Datei erneut renderst.
devtools::build_readme()

## Prüfe nach einem neuen Bioconductor-Release (normalerweise im April und
## Oktober), was du eventuell aktualisieren musst (meistens nichts), unter
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Diese Vorlage wurde mit https://lcolladotor.github.io/biocthis/ erstellt
