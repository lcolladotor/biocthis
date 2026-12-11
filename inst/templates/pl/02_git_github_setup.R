## Ominął cię poprzedni krok? Ten o tworzeniu twojego pakietu
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## ************************
## Skonfiguruj Git i GitHub
## ************************

## Szczegółowy opis każdego kroku tego skryptu (po angielsku) znajdziesz tutaj:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Pamiętaj, że Bioconductor nie dopuszcza plików *.Rproj,
## więc przede wszystkim musimy dodać je do ignorowanych
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Wybierz utworzenie commita, a potem restart RStudio
## Jeśli nie masz zainstalowanego gita, bardzo przyda ci się lektura
## "Happy Git and GitHub for the useR" na https://happygitwithr.com/.

## Po restarcie musimy zmienić nazwę domyślnego brancha Git na "devel",
## ponieważ to nowy standard w Bioconductor. Możesz pominąć ten krok,
## ale później będziesz musieć używać bardziej skomplikowanych poleceń.
## Dlatego zdecydowanie zalecamy używanie brancha Git "devel"!
usethis::git_default_branch_rename(to = "devel")

## Teraz połączymy twoje lokalne repozytorium git z GitHubem. Możesz chcieć
## użyć argumentów `organisation` i `private`
args(usethis::use_github)

## Jeśli uruchamiasz use_github() po raz pierwszy, może być też konieczne
## uruchomienie:
usethis::gh_token_help()
## Powyższe polecenie zasugeruje, aby przeczytać więcej na
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## gdzie znajdziesz najnowsze zalecenia autorów usethis dotyczące
## konfiguracji połączenia R z GitHubem.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Wpisz swój token GitHuba, a nie hasło! W przeciwnym razie możesz natrafić
## na ten problem: https://github.com/r-lib/usethis/issues/1347

## W niektórych sytuacjach gitcreds::gitcreds_set() może nie działać. Na
## przykład gitcreds::gitcreds_set() nie jest obsługiwane w Linuksie, jak
## opisano w https://github.com/r-lib/gitcreds/issues/29. W takich sytuacjach
## musisz skorzystać ze starszego sposobu, czyli edycji pliku .Renviron
## z zawartością podobną do poniższej (zwróć uwagę na pustą linię na końcu!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Następnie uruchom ponownie sesję R.
rstudioapi::restartSession()
## Edytowanie pliku .Renviron jest teraz zdecydowanie odradzane, ponieważ
## przechowuje on twój osobisty token dostępu (PAT) GitHuba jako zwykły tekst,
## zamiast bezpieczniejszego sposobu, który zapewnia gitcreds.

## Teraz uruchom use_github()
usethis::use_github()
## Postępuj zgodnie z wyświetlanymi instrukcjami, np. uruchom w terminalu:
## git push --set-upstream origin devel

## Przejdź do następnego kroku: konfiguracji podstawowych plików twojego pakietu
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Ten szablon został utworzony za pomocą https://lcolladotor.github.io/biocthis/
