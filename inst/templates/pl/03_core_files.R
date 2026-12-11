## Ominął cię poprzedni krok? Ten o konfiguracji Git i GitHuba
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## *****************************************************************
## Skonfiguruj podstawowe pliki pakietu przyjaznego dla Bioconductor
## *****************************************************************

## Szczegółowy opis każdego kroku tego skryptu (po angielsku) znajdziesz tutaj:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Edytuj plik DESCRIPTION swojego pakietu
## Szczegóły znajdziesz na https://r-pkgs.org/description.html
## oraz na http://contributions.bioconductor.org/description.html

## Przykład znajdziesz na
## https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION

## Przynajmniej zmień wersję na 0.99.0 (lub niższą), ponieważ to numer wersji,
## którego musisz używać w Bioconductor.

## Dodaj też pole biocViews, na przykład:
## biocViews: Software

## Wiele pakietów Bioconductor używa następującej licencji:
## license: Artistic-2.0

## Możesz też dodać pole Date, które jest używane podczas tworzenia informacji
## o cytowaniu pakietu. Użyj formatu RRRR-MM-DD. Na przykład:
## Date: 2020-04-29

## Ta funkcja ustawia za ciebie wszystkie te wartości domyślne
biocthis::use_bioc_description()
## Mimo to nadal musisz ręcznie edytować niektóre części
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Utwórz swój plik README.Rmd
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Dostosuj go według potrzeb. Możesz też zainstalować swój pakiet za pomocą
## devtools::build() lub skrótu klawiszowego RStudio:
## macOS: command + shift + B
## Windows: control + shift + B

## Kliknij przycisk `knit` w swoim pliku README.Rmd, aby utworzyć plik
## README.md.

## Dodaj plik NEWS.md
## Więcej szczegółów o plikach NEWS w Bioconductor znajdziesz na
## http://bioconductor.org/developers/package-guidelines/#news
biocthis::use_bioc_news_md()

## Dodaj informacje dla użytkowników i osób współtworzących pakiet
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Dodaj odznaki (badges) do pliku README.Rmd
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## UWAGA: jeśli twój pakiet Bioconductor jest pakietem danych eksperymentalnych,
## adnotacji lub workflow, musisz edytować powstałe odznaki!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Włącz testy
usethis::use_testthat()
usethis::use_test("example_test") ## covr wymaga co najmniej jednego testu
usethis::use_coverage()

## Ponownie wykonaj knit pliku README.Rmd, aby zaktualizować plik README.md
devtools::build_readme()

## Dodaj szablon winiety. Jej tytuł jest po angielsku, ponieważ dokumentacja
## pakietów Bioconductor jest po angielsku.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Jeśli twój pakiet będzie zawierał dane, najpierw zapoznaj się z wytycznymi
## Bioconductor na https://contributions.bioconductor.org/data.html. Następnie
## utwórz w inst/scripts/ skrypt dokumentujący, jak powstały twoje dane, który
## na końcu zapisuje je w data/ bez ustawiania LazyData: true w pliku
## DESCRIPTION:
# biocthis::use_bioc_data_raw("my_data")

## Dodaj przyjazny dla Bioconductor workflow GitHub Actions do sprawdzania
## pakietu. Włącza on kroki pkgdown i testthat, zgodne z resztą tego skryptu.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Musisz wejść na https://github.com/{{github_spec_lowercase}}/settings/actions
## i włączyć:
## > Workflow permissions > Read and write permissions
## Następnie kliknij "Save", zanim przejdziesz do dalszych instrukcji z tego
## skryptu.

## Chociaż biocthis::use_bioc_github_action() ma argumenty dla wszystkich tych
## opcji, jeśli zostały one pominięte oraz:
## * twój pakiet nie ma testów testthat, użyj: has_testthat = 'false'
## * nie chcesz uruchamiać kroku covr, użyj: run_covr = 'false'
## * nie chcesz używać pkgdown, użyj: run_pkgdown = 'false'
## * nie chcesz budować obrazu docker, użyj: run_docker = 'false'
## * chcesz testować tylko na niektórych systemach operacyjnych, edytuj
##   check_os, np.: check_os = 'linux' (domyślnie 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Skonfiguruj swoją globalną konfigurację git
usethis::edit_git_config()
## Użyj danych zgodnych z twoim kontem GitHub
## Przykładowa zawartość (wcięcie 4 spacjami):
# [user]
#     name = Twoje Imię i Nazwisko
#     email = twoj.email@gdzies.com
#

## Skonfiguruj plik css dla pkgdown
biocthis::use_bioc_pkgdown_css()

## Zainstaluj pakiet lokalnie przed zbudowaniem strony z dokumentacją
devtools::install()

## ************************* POCZĄTEK OSTRZEŻENIA ***************************
## OSTRZEŻENIE: zrób git commit przed uruchomieniem następnej funkcji!
## W przeciwnym razie możesz stracić swoją pracę!!!
## ************************* KONIEC OSTRZEŻENIA *****************************
##
## Wykonaj wdrożenie z pkgdown co najmniej raz lokalnie, aby działały
## automatyczne aktualizacje z GitHub Actions. Tworzy to branch gh-pages
## w twoim repozytorium GitHub w taki sposób, że pkgdown go rozpozna i będzie
## mógł go później używać.
pkgdown::deploy_to_branch() ## Przed uruchomieniem sprawdź OSTRZEŻENIE powyżej!

## Więcej szczegółów o tworzeniu pakietów znajdziesz na:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Przejdź do następnego kroku: aktualizacji kodu pakietu przed "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Ten szablon został utworzony za pomocą https://lcolladotor.github.io/biocthis/
