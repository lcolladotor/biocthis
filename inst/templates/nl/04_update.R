## Heb je de vorige stap gemist? Die over het instellen van de kernbestanden van
## je R-pakket.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## **********************************************
## Werk de code van je pakket bij voor een commit
## **********************************************

## Voor een gedetailleerde uitleg van elke stap in dit script (in het Engels), zie
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Geef de code in je pakket automatisch opnieuw een Bioconductor-vriendelijke
## opmaak
## Je kunt deze functie combineren met de knop "Reformat code" van RStudio in
## het uitklapmenu van de toverstaf. De sneltoets is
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

## Maak de documentatiebestanden opnieuw
devtools::document()

## Misschien moet je ook de README.md bijwerken door het README.Rmd-bestand
## opnieuw te renderen.
devtools::build_readme()

## Bekijk na een nieuwe release van Bioconductor (meestal in april en oktober)
## wat je misschien moet bijwerken (meestal niets) op
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Dit sjabloon is gemaakt met https://lcolladotor.github.io/biocthis/
