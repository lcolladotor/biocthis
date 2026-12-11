## Vous avez manqué l'étape précédente ? Celle où vous configurez les fichiers
## principaux de votre package R.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## ***********************************************************
## Mettre à jour le code de votre package avant un commit
## ***********************************************************

## Pour une explication détaillée de chaque étape de ce script (en anglais), consultez
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Remettez automatiquement en forme le code de votre package dans un style
## compatible avec Bioconductor
## Notez que vous pouvez combiner cette fonction avec le bouton "Reformat code"
## de RStudio, dans le menu de la baguette magique. Le raccourci clavier est
## macOS : shift + command + A
## Windows : shift + control + A
styler::style_pkg(transformers = biocthis::bioc_style())
styler::style_dir(usethis::proj_path("dev"), transformers = biocthis::bioc_style())
styler::style_dir(
    usethis::proj_path("vignettes"),
    transformers = biocthis::bioc_style(),
    filetype = "Rmd"
)
styler::style_file(usethis::proj_path("README.Rmd"), transformers = biocthis::bioc_style())

## Régénérez les fichiers de documentation
devtools::document()

## Vous devrez peut-être aussi mettre à jour le README.md en refaisant le rendu
## du fichier README.Rmd.
devtools::build_readme()

## Après une nouvelle version de Bioconductor (généralement en avril et en
## octobre), vérifiez ce que vous pourriez avoir à mettre à jour (en général
## rien) sur
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Ce modèle a été créé avec https://lcolladotor.github.io/biocthis/
