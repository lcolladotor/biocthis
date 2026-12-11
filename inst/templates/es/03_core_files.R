## ¿Te saltaste el paso anterior? El de configurar Git y GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ******************************************************************
## Configura los archivos principales de tu paquete para Bioconductor
## ******************************************************************

## Para una explicación detallada de cada paso de este script, consulta
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts_es.html#core-files

## Edita el archivo DESCRIPTION de tu paquete
## Revisa https://r-pkgs.org/description.html para más detalles
## así como http://contributions.bioconductor.org/description.html

## Revisa https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## para ver un ejemplo.

## Como mínimo, querrás cambiar la versión a 0.99.0 (o menor), ya que ese es
## el número de versión que tendrás que usar con Bioconductor.

## También querrás agregar el campo biocViews, por ejemplo:
## biocViews: Software

## Muchos paquetes de Bioconductor usan la siguiente licencia:
## license: Artistic-2.0

## Quizás también quieras agregar el campo Date, que se usa al crear la
## información para citar tu paquete. Usa el formato AAAA-MM-DD. Por ejemplo:
## Date: 2020-04-29

## Esta función configura todos estos valores por ti
biocthis::use_bioc_description()
## Sin embargo, todavía tienes que editar algunas partes a mano
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Crea tu archivo README.Rmd
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Edítalo como sea necesario. Quizás también quieras instalar tu paquete con
## devtools::build() o con el atajo de teclado de RStudio:
## macOS: command + shift + B
## Windows: control + shift + B

## Haz clic en el botón `knit` de tu archivo README.Rmd para crear el archivo
## README.md.

## Agrega un archivo NEWS.md
## Revisa http://bioconductor.org/developers/package-guidelines/#news para más
## detalles sobre los archivos NEWS en Bioconductor.
biocthis::use_bioc_news_md()

## Agrega información para tus usuarios y para quienes contribuyan
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Agrega insignias (badges) a tu archivo README.Rmd
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## NOTA: si tu paquete de Bioconductor es de datos experimentales, de anotación
## o un workflow, ¡tendrás que editar las insignias que resulten!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Habilita las pruebas (tests)
usethis::use_testthat()
usethis::use_test("example_test") ## Necesitas al menos una prueba para correr covr
usethis::use_coverage()

## Vuelve a hacer knit de tu README.Rmd para actualizar tu archivo README.md
devtools::build_readme()

## Agrega una plantilla de viñeta. Su título está en inglés, ya que la
## documentación de los paquetes de Bioconductor está en inglés.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Si tu paquete va a incluir datos, primero revisa las guías de Bioconductor
## en https://contributions.bioconductor.org/data.html. Luego crea un script
## en inst/scripts/ para documentar cómo creaste tus datos, que termina
## guardándolos en data/ sin usar LazyData: true en tu archivo DESCRIPTION:
# biocthis::use_bioc_data_raw("my_data")

## Agrega un workflow de GitHub Actions compatible con Bioconductor para revisar
## tu paquete. Esto habilita los pasos de pkgdown y testthat que corresponden
## al resto de este script.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Tendrás que ir a https://github.com/{{github_spec_lowercase}}/settings/actions
## y habilitar:
## > Workflow permissions > Read and write permissions
## Luego haz clic en "Save" antes de continuar con las instrucciones de este script.

## Aunque biocthis::use_bioc_github_action() tiene argumentos para todas estas
## opciones, si no los usaste y:
## * tu paquete no tiene pruebas de testthat, usa: has_testthat = 'false'
## * no quieres correr el paso de covr, usa: run_covr = 'false'
## * no quieres usar pkgdown, usa: run_pkgdown = 'false'
## * no quieres construir una imagen de docker, usa: run_docker = 'false'
## * solo quieres probar en algunos sistemas operativos, edita check_os, como:
##   check_os = 'linux' (por defecto es 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Configura tu archivo global de git
usethis::edit_git_config()
## Usa la información que corresponde a tu cuenta de GitHub
## Contenido de ejemplo (con 4 espacios de sangría):
# [user]
#     name = Tu Nombre Completo
#     email = tu.correo@algun.lugar.com
#

## Configura tu archivo css de pkgdown
biocthis::use_bioc_pkgdown_css()

## Instala tu paquete localmente antes de construir la página web de documentación
devtools::install()

## ************************* INICIO DE LA ADVERTENCIA *************************
## ADVERTENCIA: ¡haz un git commit antes de correr la siguiente función!
## ¡¡¡De lo contrario, puedes perder tu trabajo!!!
## ************************* FIN DE LA ADVERTENCIA ****************************
##
## Despliega con pkgdown al menos una vez localmente para que funcionen las
## actualizaciones automáticas desde GitHub Actions. Esto crea el branch
## gh-pages en tu repositorio de GitHub de tal forma que pkgdown lo reconozca
## y lo pueda usar después.
pkgdown::deploy_to_branch() ## ¡Revisa la ADVERTENCIA de arriba antes de correr esto!

## Para más detalles sobre cómo desarrollar paquetes, revisa:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Pasa al siguiente paso: actualizar el código de tu paquete antes de un "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Esta plantilla fue creada con https://lcolladotor.github.io/biocthis/
