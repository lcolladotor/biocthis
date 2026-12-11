## ¿Te saltaste el paso anterior? El de crear tu paquete
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## *************************
## Configura Git y GitHub
## *************************

## Para una explicación detallada de cada paso de este script (en inglés), consulta
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Bioconductor no permite archivos *.Rproj,
## así que tenemos que ignorarlos antes que cualquier otra cosa
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Elige la opción de hacer el commit y luego la de reiniciar RStudio
## Si no tienes git instalado, te será muy útil leer
## "Happy Git and GitHub for the useR" en https://happygitwithr.com/.

## Después de reiniciar, tenemos que cambiar el nombre del branch principal de
## Git a "devel", ya que es el nuevo estándar en Bioconductor. Puedes saltarte
## este paso, pero más adelante tendrás que usar comandos más complicados.
## ¡Así que te recomendamos mucho que uses el branch "devel" de Git!
usethis::git_default_branch_rename(to = "devel")

## Ahora conectamos tu repositorio local de git con GitHub. Quizás quieras usar
## los argumentos `organisation` y `private`
args(usethis::use_github)

## Si es la primera vez que corres use_github(), quizás también tengas que correr:
usethis::gh_token_help()
## El comando anterior te sugerirá leer más en
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## que contiene las recomendaciones más recientes de los autores de usethis
## para configurar la conexión entre R y GitHub.
usethis::create_github_token()
gitcreds::gitcreds_set()
## ¡Escribe tu token de GitHub, no tu contraseña! De lo contrario, podrías
## tener este problema: https://github.com/r-lib/usethis/issues/1347

## En algunas situaciones, gitcreds::gitcreds_set() podría no funcionar. Por
## ejemplo, gitcreds::gitcreds_set() no funciona en Linux, como se discute en
## https://github.com/r-lib/gitcreds/issues/29. En esas situaciones, tienes
## que usar el método anterior de editar tu archivo .Renviron con un contenido
## como el siguiente (¡nota la línea vacía al final!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Luego reinicia tu sesión de R.
rstudioapi::restartSession()
## Ya no se recomienda editar el archivo .Renviron, ya que guarda tu token de
## acceso personal (PAT) de GitHub como texto simple, en lugar de usar el
## método más seguro que ofrece gitcreds.

## Ahora corre use_github()
usethis::use_github()
## Sigue las instrucciones que aparezcan, como correr en la terminal:
## git push --set-upstream origin devel

## Pasa al siguiente paso: configurar los archivos principales de tu paquete
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Esta plantilla fue creada con https://lcolladotor.github.io/biocthis/
