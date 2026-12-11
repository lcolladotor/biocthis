## Hai saltato il passaggio precedente? Quello sulla configurazione dei file
## principali del pacchetto R.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## *******************************************************
## Aggiorna il codice del tuo pacchetto prima di un commit
## *******************************************************

## Per una spiegazione dettagliata di ogni passaggio dello script (in inglese), vedi
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Cambia automaticamente lo stile del codice del tuo pacchetto in un formato
## compatibile con Bioconductor
## Nota che puoi abbinare questa funzione al pulsante "Reformat code" di RStudio
## nel menu a tendina della bacchetta magica. La scorciatoia da tastiera è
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

## Rigenera i file di documentazione
devtools::document()

## Potresti anche dover aggiornare il README.md rigenerando il file
## README.Rmd.
devtools::build_readme()

## Dopo una nuova release di Bioconductor (di solito ad aprile e a ottobre),
## controlla cosa potresti dover aggiornare (di solito niente) su
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Questo modello è stato creato con https://lcolladotor.github.io/biocthis/
