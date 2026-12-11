## Gik du glip af det forrige trin? Det om at oprette din pakke
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## *******************
## Opsæt Git og GitHub
## *******************

## En detaljeret forklaring af hvert trin i dette script (på engelsk) findes på
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Bemærk, at Bioconductor ikke tillader *.Rproj-filer,
## så vi skal ignorere dem før alt andet
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Vælg at lave et commit og derefter at genstarte RStudio
## Hvis du ikke har git installeret, vil du have stor gavn af at læse
## "Happy Git and GitHub for the useR" på https://happygitwithr.com/.

## Efter genstarten skal vi omdøbe standard-branchen i Git til "devel", da
## det er den nye standard hos Bioconductor. Du kan vælge at springe dette
## trin over, men så skal du senere bruge mere komplicerede kommandoer.
## Så vi anbefaler stærkt, at du bruger Git-branchen "devel"!
usethis::git_default_branch_rename(to = "devel")

## Nu forbinder vi dit lokale git-repository med GitHub. Du vil måske bruge
## argumenterne `organisation` og `private`
args(usethis::use_github)

## Hvis det er første gang, du kører use_github(), skal du måske også køre:
usethis::gh_token_help()
## Kommandoen ovenfor foreslår, at du læser mere på
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## som indeholder usethis-forfatternes nyeste anbefalinger til at konfigurere
## forbindelsen mellem R og GitHub.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Skriv dit GitHub-token, ikke din adgangskode! Ellers kan du løbe ind i dette
## problem: https://github.com/r-lib/usethis/issues/1347

## I nogle situationer virker gitcreds::gitcreds_set() måske ikke. For eksempel
## understøttes gitcreds::gitcreds_set() ikke på Linux, som diskuteret på
## https://github.com/r-lib/gitcreds/issues/29. I disse situationer skal du
## bruge den gamle metode og redigere din .Renviron-fil med indhold som
## dette (bemærk den tomme linje til sidst!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Genstart derefter din R-session.
rstudioapi::restartSession()
## Det frarådes nu kraftigt at redigere .Renviron, da den gemmer dit personlige
## GitHub-adgangstoken (PAT) som almindelig tekst i stedet for at bruge den mere
## sikre metode, som gitcreds tilbyder.

## Kør nu use_github()
usethis::use_github()
## Følg eventuelle anvisninger, såsom at køre dette i terminalen:
## git push --set-upstream origin devel

## Videre til næste trin: opsætning af kernefilerne i din pakke
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Denne skabelon blev lavet med https://lcolladotor.github.io/biocthis/
