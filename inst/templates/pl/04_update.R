## Ominął cię poprzedni krok? Ten o konfiguracji podstawowych plików
## pakietu R.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## **************************************
## Zaktualizuj kod pakietu przed commitem
## **************************************

## Szczegółowy opis każdego kroku tego skryptu (po angielsku) znajdziesz tutaj:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Automatycznie zmień styl kodu w pakiecie na format przyjazny dla
## Bioconductor
## Zwróć uwagę, że tę funkcję możesz połączyć z przyciskiem "Reformat code"
## w RStudio, dostępnym w rozwijanym menu z magiczną różdżką. Skrót klawiszowy:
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

## Wygeneruj ponownie pliki dokumentacji
devtools::document()

## Może być też konieczne zaktualizowanie README.md przez ponowne
## wygenerowanie pliku README.Rmd.
devtools::build_readme()

## Po nowym wydaniu Bioconductor (zwykle w kwietniu i październiku) sprawdź,
## co trzeba zaktualizować (zwykle nic) na
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Ten szablon został utworzony za pomocą https://lcolladotor.github.io/biocthis/
