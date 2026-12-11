## ********************
## Crea el paquete de R
## ********************

## Para una explicación detallada de cada paso de este script (en inglés), consulta
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Para empezar, instala R desde https://cran.r-project.org/
## y RStudio Desktop desde https://posit.co/download/rstudio-desktop/
## Ambos son gratuitos.

## Después, abre RStudio, ya que el código que vas a correr funciona mejor
## dentro de RStudio porque es interactivo.

## Luego, quizás necesites instalar varios paquetes de R, lo cual puedes hacer
## con el siguiente código, que solo instala los que todavía no tienes:
if (!requireNamespace("BiocManager", quietly = TRUE)) {
    install.packages("BiocManager")
}
dev_pkgs <- c(
    "available",
    "BiocCheck",
    "BiocStyle",
    "biocthis",
    "devtools",
    "knitr",
    "pkgdown",
    "RefManageR",
    "rmarkdown",
    "rstudioapi",
    "sessioninfo",
    "styler",
    "usethis"
)
dev_pkgs <- dev_pkgs[!dev_pkgs %in% rownames(installed.packages())]
if (length(dev_pkgs) > 0) {
    BiocManager::install(dev_pkgs)
}
## BiocManager instala paquetes tanto de CRAN como de Bioconductor. Para revisar
## si los paquetes que ya tenías están actualizados, usa:
BiocManager::valid()
## En caso de que quieras la versión de desarrollo de biocthis desde GitHub
# BiocManager::install("lcolladotor/biocthis")

## Aquí tienes un resumen muy breve de para qué sirven estos paquetes:
## * available: para revisar el nombre de tu paquete
## * BiocCheck: para revisar que tu paquete sigue las guías de Bioconductor
## * BiocManager: para instalar paquetes de Bioconductor
## * BiocStyle: para darle estilo a tu viñeta y hacer ligas a otros paquetes
## * devtools: para desarrollar paquetes de R
## * knitr: para hacer tu viñeta
## * pkgdown: para crear páginas web de documentación muy bonitas
## * RefManageR: para citar otros paquetes en la viñeta de tu paquete
## * rmarkdown: para hacer el README.md y procesar tu viñeta
## * rstudioapi: para navegar entre archivos en RStudio
## * sessioninfo: para obtener información detallada de tu sesión de R, útil
##   para ti y para tus usuarios
## * usethis: para crear plantillas que le darán un gran impulso al trabajo
##   en tu paquete de R


## Los nombres de los paquetes tienen ciertas reglas. También puedes usar:
available::available("{{Package}}")
## para revisar que nadie más esté usando el nombre de tu paquete y que no
## tenga un significado que quizás no conozcas.

usethis::create_package("{{Package}}")
## Esto abre una nueva ventana en RStudio

## Nota: si creas paquetes con frecuencia, revisa la ayuda de
## usethis::use_description() para saber cómo configurar algunos de tus datos
## de autor(a) en R por defecto.

## Agrega los archivos para desarrollar tu paquete con biocthis. Estos scripts
## también están disponibles en otros idiomas, como inglés (en), con el código
## de abajo. Revisa ?biocthis::use_bioc_pkg_templates para ver todos los idiomas.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Pasa al siguiente paso: configurar Git y GitHub para tu paquete
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Esta plantilla fue creada con https://lcolladotor.github.io/biocthis/
