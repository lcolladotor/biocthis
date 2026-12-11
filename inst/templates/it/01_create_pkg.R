## *******************
## Crea il pacchetto R
## *******************

## Per una spiegazione dettagliata di ogni passaggio dello script (in inglese), vedi
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Per iniziare, installa R da https://cran.r-project.org/
## e RStudio Desktop da https://posit.co/download/rstudio-desktop/
## Sono entrambi gratuiti.

## Poi apri RStudio, perché il codice che eseguirai funziona meglio
## all'interno di RStudio, che è interattivo.

## Poi potresti dover installare diversi pacchetti R, cosa che puoi fare
## con il codice seguente, che installa solo quelli che non hai ancora:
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
## BiocManager installa pacchetti sia da CRAN sia da Bioconductor. Per
## controllare che i pacchetti che avevi già siano aggiornati, usa:
BiocManager::valid()
## Se vuoi la versione di sviluppo di biocthis da GitHub
# BiocManager::install("lcolladotor/biocthis")

## Ecco un riassunto molto breve di a cosa servono questi pacchetti:
## * available: per controllare il nome del tuo pacchetto
## * BiocCheck: per controllare che il tuo pacchetto segua le linee guida di
##   Bioconductor
## * BiocManager: per installare pacchetti di Bioconductor
## * BiocStyle: per dare stile alla tua vignette e creare link ad altri pacchetti
## * devtools: per sviluppare pacchetti R
## * knitr: per creare la tua vignette
## * pkgdown: per creare bellissimi siti web di documentazione
## * RefManageR: per citare altri pacchetti nella vignette del tuo pacchetto
## * rmarkdown: per creare il README.md ed elaborare la tua vignette
## * rstudioapi: per spostarti tra i file in RStudio
## * sessioninfo: per ottenere informazioni dettagliate sulla tua sessione R,
##   utili a te e ai tuoi utenti
## * usethis: per creare modelli che daranno una bella spinta al lavoro sul tuo
##   pacchetto R


## I nomi dei pacchetti devono rispettare alcune regole. Puoi anche usare:
available::available("{{Package}}")
## per controllare che il nome del tuo pacchetto non sia già preso e che non
## abbia un significato che magari non conosci.

usethis::create_package("{{Package}}")
## Questo apre una nuova finestra in RStudio

## Nota: se crei pacchetti spesso, consulta l'aiuto di
## usethis::use_description() per sapere come impostare come predefiniti alcuni
## dei tuoi dati di autore in R.

## Aggiungi i file di sviluppo del pacchetto di biocthis. Questi script sono
## disponibili anche in altre lingue, come l'inglese (en), con il codice qui
## sotto. Consulta ?biocthis::use_bioc_pkg_templates per vedere tutte le lingue.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Passa al passaggio successivo: configurare Git e GitHub per il tuo pacchetto
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Questo modello è stato creato con https://lcolladotor.github.io/biocthis/
