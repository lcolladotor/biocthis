## Hoppa du over det førre steget? Det om å setje opp kjernefilene i
## R-pakken din.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## **********************************************
## Oppdater koden i pakken din før ein git commit
## **********************************************

## For ei detaljert forklaring av kvart steg i dette skriptet (på engelsk), sjå
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Formater koden i pakken din automatisk på nytt i eit Bioconductor-vennleg
## format
## Merk at du kan bruke denne funksjonen saman med knappen "Reformat code" i
## RStudio, i nedtrekksmenyen med tryllestaven. Tastatursnarvegen er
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

## Lag dokumentasjonsfilene på nytt
devtools::document()

## Du må kanskje òg oppdatere README.md ved å byggje README.Rmd-fila på
## nytt.
devtools::build_readme()

## Etter ei ny Bioconductor-utgåve (vanlegvis i april og oktober), sjå kva
## du kanskje må oppdatere (som regel ingenting) på
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Denne malen vart laga med https://lcolladotor.github.io/biocthis/
