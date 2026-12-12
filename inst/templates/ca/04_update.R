## T'has saltat el pas anterior? El de configurar els fitxers principals del
## teu paquet d'R.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## ***************************************************
## Actualitza el codi del teu paquet abans d'un commit
## ***************************************************

## Per a una explicació detallada de cada pas d'aquest script, consulta
## https://lcolladotor.github.io/biocthis/articles/ca/biocthis_dev_scripts_ca.html#update

## Canvia automàticament l'estil del codi del teu paquet a un format
## compatible amb Bioconductor
## Fixa't que pots combinar aquesta funció amb el botó "Reformat code"
## d'RStudio, al menú de la vareta màgica. La drecera de teclat és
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

## Torna a generar els fitxers de documentació
devtools::document()

## Potser també hauràs d'actualitzar el README.md tornant a generar el
## fitxer README.Rmd.
devtools::build_readme()

## Després d'una nova versió de Bioconductor (normalment a l'abril i a
## l'octubre), comprova què hauries d'actualitzar (normalment res) a
## https://lcolladotor.github.io/biocthis/articles/ca/biocthis_ca.html#after-a-new-bioconductor-release

## Aquesta plantilla s'ha creat amb https://lcolladotor.github.io/biocthis/
