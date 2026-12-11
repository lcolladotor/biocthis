## Praleidote ankstesnį žingsnį? Tą, kuriame kuriate savo paketą
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## ************************
## Git ir GitHub nustatymas
## ************************

## Išsamų kiekvieno šio skripto žingsnio paaiškinimą (anglų kalba) rasite
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Atkreipkite dėmesį, kad Bioconductor neleidžia *.Rproj failų,
## todėl pirmiausia turime nurodyti git juos ignoruoti
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Pasirinkite padaryti commit'ą, tada perkrauti RStudio
## Jei neturite įdiegto git, jums labai pravers perskaityti
## "Happy Git and GitHub for the useR" adresu https://happygitwithr.com/.

## Po perkrovimo turime pakeisti numatytojo Git branch'o pavadinimą į "devel",
## nes tai naujas Bioconductor standartas. Galite šį žingsnį praleisti, bet
## vėliau teks naudoti sudėtingesnes komandas. Todėl primygtinai
## rekomenduojame naudoti Git branch'ą "devel"!
usethis::git_default_branch_rename(to = "devel")

## Toliau prijungsime jūsų vietinę git saugyklą prie GitHub. Galbūt norėsite
## naudoti argumentus `organisation` ir `private`
args(usethis::use_github)

## Jei use_github() paleidžiate pirmą kartą, gali tekti paleisti ir:
usethis::gh_token_help()
## Ši komanda pasiūlys daugiau paskaityti adresu
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## kur pateikiamos naujausios usethis autorių rekomendacijos, kaip
## sukonfigūruoti R ryšį su GitHub.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Įveskite savo GitHub token'ą, o ne slaptažodį! Kitaip galite susidurti su
## šia problema: https://github.com/r-lib/usethis/issues/1347

## Kai kuriais atvejais gitcreds::gitcreds_set() gali neveikti. Pavyzdžiui,
## gitcreds::gitcreds_set() nepalaikomas Linux sistemoje, kaip aptariama
## https://github.com/r-lib/gitcreds/issues/29. Tokiais atvejais turėsite
## naudoti senąjį būdą ir redaguoti savo .Renviron failą, įrašydami tokį
## turinį (atkreipkite dėmesį į tuščią eilutę pabaigoje!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Tada iš naujo paleiskite R sesiją.
rstudioapi::restartSession()
## Dabar .Renviron redaguoti primygtinai nerekomenduojama, nes jame jūsų
## GitHub asmeninis prieigos token'as (PAT) saugomas paprastu tekstu, užuot
## naudojus saugesnį gitcreds siūlomą būdą.

## Dabar paleiskite use_github()
usethis::use_github()
## Vykdykite visus pasirodančius nurodymus, pvz., paleiskite terminale:
## git push --set-upstream origin devel

## Pereikite prie kito žingsnio: pagrindinių jūsų paketo failų nustatymo
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Šis šablonas sukurtas naudojant https://lcolladotor.github.io/biocthis/
