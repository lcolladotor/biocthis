## Gik du glip af det forrige trin? Det om at opsætte kernefilerne i
## R-pakken.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## *************************************
## Opdater din pakkes kode før et commit
## *************************************

## En detaljeret forklaring af hvert trin i dette script (på engelsk) findes på
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Omformatér automatisk koden i din pakke til et Bioconductor-venligt
## format
## Bemærk, at du kan kombinere denne funktion med RStudios knap "Reformat code"
## i rullemenuen med tryllestaven. Tastaturgenvejen er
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

## Generér dokumentationsfilerne igen
devtools::document()

## Du skal måske også opdatere README.md ved at rendere README.Rmd-filen
## igen.
devtools::build_readme()

## Efter en ny Bioconductor-udgivelse (typisk i april og oktober) kan du tjekke,
## hvad du eventuelt skal opdatere (som regel intet), på
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Denne skabelon blev lavet med https://lcolladotor.github.io/biocthis/
