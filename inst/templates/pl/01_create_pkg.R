## ***************
## Utwórz pakiet R
## ***************

## Szczegółowy opis każdego kroku tego skryptu (po angielsku) znajdziesz tutaj:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Na początek zainstaluj R ze strony https://cran.r-project.org/
## oraz RStudio Desktop ze strony https://posit.co/download/rstudio-desktop/
## Oba programy są bezpłatne.

## Następnie otwórz RStudio, ponieważ kod, który uruchomisz, działa najlepiej
## w RStudio dzięki jego interaktywności.

## Potem może być konieczne zainstalowanie kilku pakietów R. Możesz to zrobić
## za pomocą poniższego kodu, który instaluje tylko te, których jeszcze nie masz:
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
## BiocManager instaluje pakiety zarówno z CRAN, jak i z Bioconductor. Aby
## sprawdzić, czy pakiety, które już masz, są aktualne, użyj:
BiocManager::valid()
## Jeśli chcesz wersję rozwojową biocthis z GitHuba
# BiocManager::install("lcolladotor/biocthis")

## Oto bardzo krótkie podsumowanie, do czego przydają się te pakiety:
## * available: do sprawdzenia nazwy twojego pakietu
## * BiocCheck: do sprawdzenia, czy twój pakiet jest zgodny z wytycznymi
##   Bioconductor
## * BiocManager: do instalowania pakietów z Bioconductor
## * BiocStyle: do stylizowania twojej winiety i linkowania do innych pakietów
## * devtools: do tworzenia pakietów R
## * knitr: do tworzenia twojej winiety
## * pkgdown: do tworzenia ładnych stron internetowych z dokumentacją
## * RefManageR: do cytowania innych pakietów w winiecie twojego pakietu
## * rmarkdown: do tworzenia pliku README.md i przetwarzania twojej winiety
## * rstudioapi: do przechodzenia między plikami w RStudio
## * sessioninfo: do uzyskania szczegółowych informacji o sesji R, przydatnych
##   dla ciebie i osób korzystających z twojego pakietu
## * usethis: do tworzenia szablonów, które dadzą mocny start twojej pracy
##   nad pakietem R


## Nazwy pakietów muszą spełniać pewne reguły. Możesz też użyć:
available::available("{{Package}}")
## aby sprawdzić, czy nazwa twojego pakietu nie jest już zajęta i czy nie ma
## znaczenia, którego możesz nie znać.

usethis::create_package("{{Package}}")
## To otwiera nowe okno w RStudio

## Uwaga: jeśli często tworzysz pakiety, zajrzyj do pomocy funkcji
## usethis::use_description(), aby dowiedzieć się, jak ustawić w R domyślne
## informacje o autorstwie.

## Dodaj pliki do tworzenia pakietu z biocthis. Te skrypty są też dostępne
## w innych językach, na przykład po angielsku (en), za pomocą poniższego kodu.
## Wszystkie języki znajdziesz w ?biocthis::use_bioc_pkg_templates.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Przejdź do następnego kroku: konfiguracji Git i GitHuba dla twojego pakietu
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Ten szablon został utworzony za pomocą https://lcolladotor.github.io/biocthis/
