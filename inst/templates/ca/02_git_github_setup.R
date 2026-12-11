## T'has saltat el pas anterior? El de crear el teu paquet
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## **********************
## Configura Git i GitHub
## **********************

## Per a una explicació detallada de cada pas d'aquest script (en anglès), consulta
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Bioconductor no permet fitxers *.Rproj,
## així que els hem d'ignorar abans que qualsevol altra cosa
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Tria l'opció de fer el commit i després la de reiniciar RStudio
## Si no tens git instal·lat, et serà molt útil llegir
## "Happy Git and GitHub for the useR" a https://happygitwithr.com/.

## Després de reiniciar, hem de canviar el nom del branch principal de Git a
## "devel", ja que és el nou estàndard a Bioconductor. Pots saltar-te aquest
## pas, però més endavant hauràs de fer servir ordres més complicades.
## Així que et recomanem molt que facis servir el branch "devel" de Git!
usethis::git_default_branch_rename(to = "devel")

## Ara connectem el teu repositori local de git amb GitHub. Potser voldràs fer
## servir els arguments `organisation` i `private`
args(usethis::use_github)

## Si és la primera vegada que executes use_github(), potser també hauràs
## d'executar:
usethis::gh_token_help()
## L'ordre anterior et suggerirà que llegeixis més a
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## que conté les recomanacions més recents dels autors d'usethis per
## configurar la connexió entre R i GitHub.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Escriu el teu token de GitHub, no la teva contrasenya! Si no, podries
## tenir aquest problema: https://github.com/r-lib/usethis/issues/1347

## En algunes situacions, gitcreds::gitcreds_set() podria no funcionar. Per
## exemple, gitcreds::gitcreds_set() no funciona a Linux, tal com es comenta a
## https://github.com/r-lib/gitcreds/issues/29. En aquestes situacions, has de
## fer servir el mètode antic d'editar el teu fitxer .Renviron amb un contingut
## com el següent (fixa't en la línia buida del final!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Després reinicia la teva sessió d'R.
rstudioapi::restartSession()
## Ja no es recomana editar el fitxer .Renviron, ja que desa el teu token
## d'accés personal (PAT) de GitHub com a text pla, en lloc de fer servir el
## mètode més segur que ofereix gitcreds.

## Ara executa use_github()
usethis::use_github()
## Segueix les instruccions que apareguin, com ara executar al terminal:
## git push --set-upstream origin devel

## Passa al pas següent: configurar els fitxers principals del teu paquet
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Aquesta plantilla s'ha creat amb https://lcolladotor.github.io/biocthis/
