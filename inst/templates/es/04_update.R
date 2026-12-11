## ¿Te saltaste el paso anterior? El de configurar los archivos principales de
## tu paquete de R.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## ****************************************************
## Actualiza el código de tu paquete antes de un commit
## ****************************************************

## Para una explicación detallada de cada paso de este script (en inglés), consulta
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Cambia automáticamente el estilo del código de tu paquete a un formato
## compatible con Bioconductor
## Nota que puedes combinar esta función con el botón "Reformat code" de RStudio
## en el menú de la varita mágica. El atajo de teclado es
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

## Vuelve a generar los archivos de documentación
devtools::document()

## Quizás también tengas que actualizar el README.md volviendo a generar el
## archivo README.Rmd.
devtools::build_readme()

## Después de una nueva versión de Bioconductor (por lo general en abril y en
## octubre), revisa qué tendrías que actualizar (normalmente nada) en
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Esta plantilla fue creada con https://lcolladotor.github.io/biocthis/
