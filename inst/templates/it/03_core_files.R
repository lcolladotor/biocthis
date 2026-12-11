## Hai saltato il passaggio precedente? Quello sulla configurazione di Git e GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## **************************************************************
## Configura i file principali del tuo pacchetto per Bioconductor
## **************************************************************

## Per una spiegazione dettagliata di ogni passaggio dello script (in inglese), vedi
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Modifica il file DESCRIPTION del tuo pacchetto
## Consulta https://r-pkgs.org/description.html per i dettagli
## e anche http://contributions.bioconductor.org/description.html

## Consulta https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## per un esempio.

## Come minimo, vorrai cambiare la versione in 0.99.0 (o inferiore), perché è
## il numero di versione che dovrai usare con Bioconductor.

## Vorrai anche aggiungere il campo biocViews, per esempio:
## biocViews: Software

## Molti pacchetti di Bioconductor usano la seguente licenza:
## license: Artistic-2.0

## Potresti voler aggiungere anche il campo Date, che viene usato per creare le
## informazioni per citare il tuo pacchetto. Usa il formato AAAA-MM-GG. Per
## esempio:
## Date: 2020-04-29

## Questa funzione imposta per te tutti questi valori predefiniti
biocthis::use_bioc_description()
## Tuttavia, devi ancora modificarne alcune parti a mano
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Crea il tuo file README.Rmd
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Modificalo come necessario. Potresti voler installare il tuo pacchetto anche
## con devtools::build() o con la scorciatoia da tastiera di RStudio:
## macOS: command + shift + B
## Windows: control + shift + B

## Fai clic sul pulsante `knit` del tuo file README.Rmd per creare il file
## README.md.

## Aggiungi un file NEWS.md
## Consulta http://bioconductor.org/developers/package-guidelines/#news per
## maggiori dettagli sui file NEWS di Bioconductor.
biocthis::use_bioc_news_md()

## Aggiungi informazioni per i tuoi utenti e per chi vuole contribuire
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Aggiungi dei badge al tuo file README.Rmd
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## NOTA: se il tuo pacchetto di Bioconductor è un pacchetto di dati
## sperimentali, di annotazione o un workflow, dovrai modificare il badge
## risultante!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Abilita i test
usethis::use_testthat()
usethis::use_test("example_test") ## Ti serve almeno un test per eseguire covr
usethis::use_coverage()

## Rifai il knit del tuo README.Rmd per aggiornare il tuo file README.md
devtools::build_readme()

## Aggiungi un modello di vignette. Il suo titolo è in inglese, perché la
## documentazione dei pacchetti di Bioconductor è in inglese.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Se il tuo pacchetto includerà dei dati, consulta prima le linee guida di
## Bioconductor su https://contributions.bioconductor.org/data.html. Poi crea
## uno script in inst/scripts/ per documentare come hai creato i tuoi dati, che
## termina salvandoli in data/ senza impostare LazyData: true nel tuo file
## DESCRIPTION:
# biocthis::use_bioc_data_raw("my_data")

## Aggiungi un workflow di GitHub Actions compatibile con Bioconductor per
## controllare il tuo pacchetto. Questo abilita i passaggi di pkgdown e testthat
## che corrispondono al resto di questo script.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Dovrai andare su https://github.com/{{github_spec_lowercase}}/settings/actions
## e abilitare:
## > Workflow permissions > Read and write permissions
## Poi fai clic su "Save" prima di continuare con le istruzioni di questo script.

## Anche se biocthis::use_bioc_github_action() ha argomenti per tutte queste
## opzioni, se non li hai usati e:
## * il tuo pacchetto non ha test di testthat, usa: has_testthat = 'false'
## * non vuoi eseguire il passaggio di covr, usa: run_covr = 'false'
## * non vuoi usare pkgdown, usa: run_pkgdown = 'false'
## * non vuoi creare un'immagine docker, usa: run_docker = 'false'
## * vuoi fare i test solo su alcuni sistemi operativi, modifica check_os, come:
##   check_os = 'linux' (il valore predefinito è 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Configura il tuo file di configurazione globale di git
usethis::edit_git_config()
## Usa le informazioni che corrispondono al tuo account GitHub
## Contenuto di esempio (indentazione di 4 spazi):
# [user]
#     name = Il Tuo Nome Completo
#     email = tua.email@da.qualche.parte.com
#

## Configura il tuo file css di pkgdown
biocthis::use_bioc_pkgdown_css()

## Installa il tuo pacchetto localmente prima di creare il sito web di
## documentazione
devtools::install()

## ************************* INIZIO AVVERTENZA ****************************
## AVVERTENZA: fai un git commit prima di eseguire la prossima funzione!
## Altrimenti puoi perdere il tuo lavoro!!!
## ************************* FINE AVVERTENZA ******************************
##
## Fai il deploy con pkgdown almeno una volta localmente, in modo che gli
## aggiornamenti automatici da GitHub Actions funzionino. Questo crea il branch
## gh-pages nel tuo repository GitHub in modo che pkgdown lo riconosca e possa
## usarlo in seguito.
pkgdown::deploy_to_branch() ## Controlla l'AVVERTENZA qui sopra prima di eseguirlo!

## Per maggiori dettagli sullo sviluppo di pacchetti, consulta:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Passa al passaggio successivo: aggiornare il codice del tuo pacchetto prima di
## un "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Questo modello è stato creato con https://lcolladotor.github.io/biocthis/
