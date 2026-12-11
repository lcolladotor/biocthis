## Heb je de vorige stap gemist? Die over het maken van je pakket
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## ***********************
## Git en GitHub instellen
## ***********************

## Voor een gedetailleerde uitleg van elke stap in dit script (in het Engels), zie
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Bioconductor staat geen *.Rproj-bestanden toe,
## dus moeten we die vóór al het andere negeren
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Kies de optie om de commit te maken en daarna om RStudio te herstarten
## Als je git niet hebt geïnstalleerd, heb je veel aan het lezen van
## "Happy Git and GitHub for the useR" op https://happygitwithr.com/.

## Na het herstarten moeten we de naam van de standaard-branch van Git
## veranderen in "devel", omdat dat de nieuwe standaard is bij Bioconductor. Je
## kunt deze stap overslaan, maar dan moet je later ingewikkeldere commando's
## gebruiken. We raden je dus sterk aan om de Git-branch "devel" te gebruiken!
usethis::git_default_branch_rename(to = "devel")

## Nu verbinden we je lokale git-repository met GitHub. Misschien wil je de
## argumenten `organisation` en `private` gebruiken
args(usethis::use_github)

## Als je use_github() voor het eerst uitvoert, moet je misschien ook uitvoeren:
usethis::gh_token_help()
## Het commando hierboven raadt je aan om meer te lezen op
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## met de nieuwste aanbevelingen van de auteurs van usethis voor het instellen
## van de verbinding tussen R en GitHub.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Typ je GitHub-token, niet je wachtwoord! Anders kun je tegen dit probleem
## aanlopen: https://github.com/r-lib/usethis/issues/1347

## In sommige situaties werkt gitcreds::gitcreds_set() misschien niet. Zo wordt
## gitcreds::gitcreds_set() niet ondersteund op Linux, zoals besproken op
## https://github.com/r-lib/gitcreds/issues/29. In die situaties moet je de
## oude methode gebruiken en je .Renviron-bestand bewerken met een inhoud zoals
## deze (let op de lege regel aan het einde!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Herstart daarna je R-sessie.
rstudioapi::restartSession()
## Het bewerken van .Renviron wordt nu sterk afgeraden, omdat je persoonlijke
## GitHub-toegangstoken (PAT) dan als gewone tekst wordt opgeslagen, in plaats
## van de veiligere aanpak die gitcreds biedt.

## Voer nu use_github() uit
usethis::use_github()
## Volg de instructies die verschijnen, zoals het uitvoeren in de terminal van:
## git push --set-upstream origin devel

## Ga naar de volgende stap: de kernbestanden van je pakket instellen
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Dit sjabloon is gemaakt met https://lcolladotor.github.io/biocthis/
