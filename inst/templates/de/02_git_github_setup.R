## Hast du den vorherigen Schritt verpasst? Den, in dem du dein Paket erstellst
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## *************************
## Git und GitHub einrichten
## *************************

## Ausführliche Erklärung jedes Schritts in diesem Skript (auf Englisch) unter
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Bioconductor erlaubt keine *.Rproj-Dateien,
## deshalb müssen wir sie vor allem anderen ignorieren
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Wähle die Option für den commit und dann für den Neustart von RStudio
## Falls du git nicht installiert hast, lohnt es sich sehr, Folgendes zu lesen:
## "Happy Git and GitHub for the useR" unter https://happygitwithr.com/.

## Nach dem Neustart müssen wir den Namen des Standard-branch von Git in
## "devel" ändern, da dies der neue Standard bei Bioconductor ist. Du kannst
## diesen Schritt überspringen, musst dann aber später kompliziertere Befehle
## verwenden. Wir empfehlen dir daher dringend, den Git-branch "devel" zu
## verwenden!
usethis::git_default_branch_rename(to = "devel")

## Jetzt verbinden wir dein lokales git-Repository mit GitHub. Eventuell möchtest
## du die Argumente `organisation` und `private` verwenden
args(usethis::use_github)

## Wenn du use_github() zum ersten Mal ausführst, musst du eventuell auch
## Folgendes ausführen:
usethis::gh_token_help()
## Der Befehl oben empfiehlt dir, mehr zu lesen unter
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## Dort findest du die neuesten Empfehlungen der Autoren von usethis, wie du
## die Verbindung zwischen R und GitHub konfigurierst.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Gib deinen GitHub-Token ein, nicht dein Passwort! Sonst könntest du auf
## dieses Problem stoßen: https://github.com/r-lib/usethis/issues/1347

## In manchen Situationen funktioniert gitcreds::gitcreds_set() vielleicht
## nicht. Zum Beispiel wird gitcreds::gitcreds_set() unter Linux nicht
## unterstützt, wie unter https://github.com/r-lib/gitcreds/issues/29
## besprochen. In diesen Situationen musst du auf die alte Methode
## zurückgreifen und deine .Renviron-Datei mit einem Inhalt wie diesem
## bearbeiten (beachte die leere Zeile am Ende!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Starte danach deine R-Sitzung neu.
rstudioapi::restartSession()
## Vom Bearbeiten der .Renviron wird inzwischen dringend abgeraten, da dein
## persönlicher GitHub-Zugriffstoken (PAT) dort als einfacher Text gespeichert
## wird, statt den sichereren Weg zu nutzen, den gitcreds bietet.

## Führe jetzt use_github() aus
usethis::use_github()
## Folge allen Aufforderungen, zum Beispiel im Terminal Folgendes auszuführen:
## git push --set-upstream origin devel

## Weiter zum nächsten Schritt: die Kerndateien deines Pakets einrichten
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Diese Vorlage wurde mit https://lcolladotor.github.io/biocthis/ erstellt
