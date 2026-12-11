## **************
## Opret R-pakken
## **************

## En detaljeret forklaring af hvert trin i dette script (på engelsk) findes på
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## For at komme i gang skal du installere R fra https://cran.r-project.org/
## og RStudio Desktop fra https://posit.co/download/rstudio-desktop/
## Begge er gratis.

## Åbn derefter RStudio, da koden, du skal køre, fungerer bedst i RStudio,
## fordi det er interaktivt.

## Derefter skal du måske installere flere R-pakker. Det kan du gøre med
## følgende kode, som kun installerer dem, du ikke har endnu:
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
## BiocManager installerer pakker fra både CRAN og Bioconductor. For at tjekke,
## om de pakker, du allerede har, er opdaterede, kan du bruge:
BiocManager::valid()
## Hvis du vil have udviklingsversionen af biocthis fra GitHub
# BiocManager::install("lcolladotor/biocthis")

## Her er et meget kort overblik over, hvad disse pakker er gode til:
## * available: til at tjekke navnet på din pakke
## * BiocCheck: til at tjekke, at din pakke følger Bioconductors retningslinjer
## * BiocManager: til at installere Bioconductor-pakker
## * BiocStyle: til at style din vignette og linke til andre pakker
## * devtools: til at udvikle R-pakker
## * knitr: til at lave din vignette
## * pkgdown: til at lave flotte dokumentationswebsites
## * RefManageR: til at citere andre pakker i din pakkes vignette
## * rmarkdown: til at lave README.md og behandle din vignette
## * rstudioapi: til at navigere mellem filer i RStudio
## * sessioninfo: til detaljerede oplysninger om din R-session, nyttige for dig
##   og dine brugere
## * usethis: til at lave skabeloner, der giver dit arbejde med din R-pakke
##   en god start


## Pakkenavne skal følge visse regler. Du kan også bruge:
available::available("{{Package}}")
## for at tjekke, at navnet på din pakke ikke er optaget, og at det ikke har
## en betydning, som du måske ikke kender.

usethis::create_package("{{Package}}")
## Dette åbner et nyt vindue i RStudio

## Bemærk: Hvis du ofte opretter pakker, så se hjælpen til
## usethis::use_description() for at se, hvordan du kan angive nogle af dine
## forfatteroplysninger i R som standard.

## Tilføj filerne til pakkeudvikling fra biocthis. Disse scripts findes også
## på andre sprog, for eksempel engelsk (en), med koden nedenfor.
## Se ?biocthis::use_bioc_pkg_templates for alle sprogene.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Videre til næste trin: opsætning af Git og GitHub til din pakke
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Denne skabelon blev lavet med https://lcolladotor.github.io/biocthis/
