## Vous avez manqué l'étape précédente ? Celle où vous créez votre package
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## ****************************
## Configurer Git et GitHub
## ****************************

## Pour une explication détaillée de chaque étape de ce script (en anglais), consultez
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Bioconductor n'accepte pas les fichiers *.Rproj,
## nous devons donc les ignorer avant toute autre chose
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Choisissez l'option pour faire le commit, puis celle pour redémarrer RStudio
## Si git n'est pas installé, il vous sera très utile de lire
## "Happy Git and GitHub for the useR" sur https://happygitwithr.com/.

## Après le redémarrage, nous devons renommer le branch principal de Git en
## "devel", qui est le nouveau standard de Bioconductor. Vous pouvez ignorer
## cette étape, mais vous devrez utiliser des commandes plus compliquées plus
## tard. Nous vous recommandons donc vivement d'utiliser le branch "devel" de Git !
usethis::git_default_branch_rename(to = "devel")

## Nous connectons maintenant votre dépôt git local à GitHub. Vous voudrez
## peut-être utiliser les arguments `organisation` et `private`
args(usethis::use_github)

## Si c'est la première fois que vous exécutez use_github(), vous devrez
## peut-être aussi exécuter :
usethis::gh_token_help()
## La commande ci-dessus vous suggérera d'en lire plus sur
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## qui contient les dernières recommandations des auteurs de usethis pour
## configurer la connexion entre R et GitHub.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Saisissez votre token GitHub, et non votre mot de passe ! Sinon, vous
## pourriez rencontrer ce problème : https://github.com/r-lib/usethis/issues/1347

## Dans certaines situations, gitcreds::gitcreds_set() peut ne pas fonctionner.
## Par exemple, gitcreds::gitcreds_set() ne fonctionne pas sous Linux, comme
## discuté sur https://github.com/r-lib/gitcreds/issues/29. Dans ces situations,
## vous devez utiliser l'ancienne méthode, qui consiste à modifier votre
## fichier .Renviron avec un contenu comme celui-ci (notez la ligne vide à la fin !) :
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Redémarrez ensuite votre session R.
rstudioapi::restartSession()
## Il est maintenant fortement déconseillé de modifier le fichier .Renviron, car
## il enregistre votre token d'accès personnel (PAT) GitHub en texte brut, au
## lieu d'utiliser la méthode plus sûre fournie par gitcreds.

## Exécutez maintenant use_github()
usethis::use_github()
## Suivez les instructions qui s'affichent, par exemple exécuter dans le terminal :
## git push --set-upstream origin devel

## Passez à l'étape suivante : configurer les fichiers principaux de votre package
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Ce modèle a été créé avec https://lcolladotor.github.io/biocthis/
