## ****************
## R paketo kūrimas
## ****************

## Išsamų kiekvieno šio skripto žingsnio paaiškinimą (anglų kalba) rasite
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Pirmiausia įdiekite R iš https://cran.r-project.org/
## ir RStudio Desktop iš https://posit.co/download/rstudio-desktop/
## Abi programas galite įdiegti nemokamai.

## Tada atidarykite RStudio, nes kodą, kurį vykdysite, geriausia vykdyti
## RStudio aplinkoje dėl interaktyvumo.

## Toliau jums gali tekti įdiegti kelis R paketus. Tai galite padaryti šiuo
## kodu, kuris įdiegia tik tuos paketus, kurių dar neturite:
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
## BiocManager įdiegia paketus ir iš CRAN, ir iš Bioconductor. Norėdami
## patikrinti, ar jau turimi paketai yra atnaujinti, naudokite:
BiocManager::valid()
## Jei norite kuriamos (development) biocthis versijos iš GitHub
# BiocManager::install("lcolladotor/biocthis")

## Štai labai trumpa santrauka, kam reikalingi šie paketai:
## * available: patikrinti jūsų paketo pavadinimą
## * BiocCheck: patikrinti, ar jūsų paketas atitinka Bioconductor gaires
## * BiocManager: įdiegti Bioconductor paketus
## * BiocStyle: jūsų vinjetės (vignette) stiliui ir nuorodoms į kitus paketus
## * devtools: kurti R paketus
## * knitr: kurti jūsų vinjetę
## * pkgdown: kurti gražias dokumentacijos svetaines
## * RefManageR: cituoti kitus paketus jūsų paketo vinjetėje
## * rmarkdown: kurti README.md ir apdoroti jūsų vinjetę
## * rstudioapi: naršyti tarp failų RStudio aplinkoje
## * sessioninfo: gauti išsamią informaciją apie R sesiją, naudingą jums ir
##   jūsų naudotojams
## * usethis: kurti šablonus, kurie padės greitai pradėti darbą su jūsų
##   R paketu


## Paketų pavadinimams taikomos tam tikros taisyklės. Taip pat galite naudoti:
available::available("{{Package}}")
## kad patikrintumėte, ar jūsų paketo pavadinimas dar neužimtas ir ar jis
## neturi reikšmės, apie kurią galbūt nežinote.

usethis::create_package("{{Package}}")
## Tai atidarys naują RStudio langą

## Pastaba: jei paketus kuriate dažnai, peržiūrėkite funkcijos
## usethis::use_description() žinyną, kad sužinotumėte, kaip R nustatyti
## kai kuriuos numatytuosius autoriaus duomenis.

## Pridėkite paketo kūrimo failus iš biocthis. Šie skriptai taip pat prieinami
## kitomis kalbomis, pvz., anglų (en), naudojant žemiau pateiktą kodą.
## Visų kalbų sąrašą rasite ?biocthis::use_bioc_pkg_templates.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Pereikite prie kito žingsnio: Git ir GitHub nustatymo jūsų paketui
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Šis šablonas sukurtas naudojant https://lcolladotor.github.io/biocthis/
