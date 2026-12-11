## Praleidote ankstesnį žingsnį? Tą, kuriame nustatote pagrindinius R paketo
## failus.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## *****************************************
## Paketo kodo atnaujinimas prieš git commit
## *****************************************

## Išsamų kiekvieno šio skripto žingsnio paaiškinimą (anglų kalba) rasite
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Automatiškai performatuokite savo paketo kodą į su Bioconductor suderinamą
## formatą
## Atkreipkite dėmesį, kad šią funkciją galite derinti su RStudio mygtuku
## "Reformat code" stebuklingos lazdelės išskleidžiamajame meniu. Spartusis
## klavišas:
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

## Iš naujo sugeneruokite dokumentacijos failus
devtools::document()

## Gali tekti atnaujinti ir README.md, iš naujo sugeneruojant README.Rmd
## failą.
devtools::build_readme()

## Po naujo Bioconductor leidimo (paprastai balandį ir spalį) patikrinkite,
## ką gali reikėti atnaujinti (dažniausiai nieko), adresu
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Šis šablonas sukurtas naudojant https://lcolladotor.github.io/biocthis/
