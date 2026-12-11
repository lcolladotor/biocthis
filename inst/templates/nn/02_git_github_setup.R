## Hoppa du over det førre steget? Det om å lage pakken din
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## *********************
## Set opp Git og GitHub
## *********************

## For ei detaljert forklaring av kvart steg i dette skriptet (på engelsk), sjå
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Merk at Bioconductor ikkje tillèt *.Rproj-filer,
## så vi må ignorere dei før alt anna
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Vel å gjere commit, og deretter å starte RStudio på nytt
## Om du ikkje har git installert, vil du truleg ha god nytte av å lese
## "Happy Git and GitHub for the useR" på https://happygitwithr.com/.

## Etter omstarten må vi endre namnet på standard-branchen i Git til "devel",
## sidan dette er den nye standarden i Bioconductor. Du kan velje å hoppe over
## dette steget, men då må du bruke meir kompliserte kommandoar seinare.
## Difor tilrår vi sterkt at du brukar "devel"-branchen i Git!
usethis::git_default_branch_rename(to = "devel")

## No koplar vi det lokale git-repoet ditt til GitHub. Du vil kanskje
## bruke argumenta `organisation` og `private`
args(usethis::use_github)

## Om det er første gong du køyrer use_github(), må du kanskje òg køyre:
usethis::gh_token_help()
## Kommandoen ovanfor vil føreslå at du les meir på
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## som inneheld dei nyaste tilrådingane frå usethis-forfattarane for
## korleis du set opp tilkoplinga mellom R og GitHub.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Skriv inn GitHub-tokenet ditt, ikkje passordet ditt! Elles kan du få dette
## problemet: https://github.com/r-lib/usethis/issues/1347

## I nokre tilfelle fungerer kanskje ikkje gitcreds::gitcreds_set(). Til dømes
## er ikkje gitcreds::gitcreds_set() støtta på Linux, som drøfta på
## https://github.com/r-lib/gitcreds/issues/29. I slike tilfelle må du
## bruke den gamle framgangsmåten der du redigerer .Renviron-fila di med
## innhald som dette (merk den tomme linja til slutt!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Start så R-økta di på nytt.
rstudioapi::restartSession()
## Det er no sterkt frårådd å redigere .Renviron, sidan fila lagrar det
## personlege tilgangstokenet ditt (PAT) for GitHub som rein tekst, i staden
## for å bruke den sikrare løysinga som gitcreds gjev.

## Køyr no use_github()
usethis::use_github()
## Følg eventuelle instruksjonar, til dømes å køyre dette i terminalen:
## git push --set-upstream origin devel

## Gå vidare til neste steg: set opp kjernefilene i pakken din
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Denne malen vart laga med https://lcolladotor.github.io/biocthis/
