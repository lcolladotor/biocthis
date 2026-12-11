## Hai saltato il passaggio precedente? Quello in cui crei il tuo pacchetto
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## **********************
## Configura Git e GitHub
## **********************

## Per una spiegazione dettagliata di ogni passaggio dello script (in inglese), vedi
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Bioconductor non accetta i file *.Rproj,
## quindi dobbiamo ignorarli prima di ogni altra cosa
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Scegli di fare il commit, poi di riavviare RStudio
## Se non hai git installato, ti sarà molto utile leggere
## "Happy Git and GitHub for the useR" su https://happygitwithr.com/.

## Dopo il riavvio, dobbiamo rinominare il branch principale di Git in "devel",
## che è il nuovo standard di Bioconductor. Puoi saltare questo passaggio, ma
## più avanti dovrai usare comandi più complicati. Quindi ti consigliamo
## vivamente di usare il branch "devel" di Git!
usethis::git_default_branch_rename(to = "devel")

## Ora colleghiamo il tuo repository git locale a GitHub. Potresti voler usare
## gli argomenti `organisation` e `private`
args(usethis::use_github)

## Se è la prima volta che esegui use_github(), potresti dover eseguire anche:
usethis::gh_token_help()
## Il comando qui sopra ti suggerirà di leggere di più su
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## che contiene le raccomandazioni più recenti degli autori di usethis per
## configurare la connessione tra R e GitHub.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Scrivi il tuo token di GitHub, non la tua password! Altrimenti potresti
## incontrare questo problema: https://github.com/r-lib/usethis/issues/1347

## In alcune situazioni, gitcreds::gitcreds_set() potrebbe non funzionare. Per
## esempio, gitcreds::gitcreds_set() non funziona su Linux, come discusso su
## https://github.com/r-lib/gitcreds/issues/29. In queste situazioni, devi
## usare il vecchio metodo, cioè modificare il tuo file .Renviron con un
## contenuto come questo (nota la riga vuota alla fine!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Poi riavvia la tua sessione R.
rstudioapi::restartSession()
## Ora è fortemente sconsigliato modificare il file .Renviron, perché salva il
## tuo token di accesso personale (PAT) di GitHub come testo semplice, invece
## di usare il metodo più sicuro offerto da gitcreds.

## Ora esegui use_github()
usethis::use_github()
## Segui le istruzioni che compaiono, come eseguire nel terminale:
## git push --set-upstream origin devel

## Passa al passaggio successivo: configurare i file principali del tuo pacchetto
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Questo modello è stato creato con https://lcolladotor.github.io/biocthis/
