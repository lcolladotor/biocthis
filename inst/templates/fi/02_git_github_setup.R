## Jäikö edellinen vaihe väliin? Se, jossa luot pakettisi
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## *********************
## Määritä Git ja GitHub
## *********************

## Yksityiskohtainen selitys tämän skriptin jokaisesta vaiheesta (englanniksi):
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Bioconductor ei salli *.Rproj-tiedostoja,
## joten ne täytyy jättää huomiotta ennen mitään muuta
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Valitse commitin tekeminen, sitten RStudion uudelleenkäynnistys
## Jos sinulla ei ole gitiä asennettuna, sinun kannattaa lukea
## "Happy Git and GitHub for the useR" osoitteessa https://happygitwithr.com/.

## Uudelleenkäynnistyksen jälkeen meidän täytyy vaihtaa Gitin oletus-branchin
## nimeksi "devel", sillä se on Bioconductorin uusi standardi. Voit ohittaa
## tämän vaiheen, mutta silloin joudut myöhemmin käyttämään monimutkaisempia
## komentoja. Suosittelemme siis vahvasti, että käytät Gitin "devel"-branchia!
usethis::git_default_branch_rename(to = "devel")

## Seuraavaksi yhdistämme paikallisen git-repositoriosi GitHubiin. Voit
## halutessasi käyttää argumentteja `organisation` ja `private`
args(usethis::use_github)

## Jos ajat use_github()-funktion ensimmäistä kertaa, saatat joutua ajamaan myös:
usethis::gh_token_help()
## Yllä oleva komento ehdottaa, että luet lisää osoitteessa
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## jossa on usethisin tekijöiden uusimmat suositukset R:n ja GitHubin
## välisen yhteyden määrittämiseen.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Kirjoita GitHub-tokenisi, älä salasanaasi! Muuten saatat törmätä tähän
## ongelmaan: https://github.com/r-lib/usethis/issues/1347

## Joissakin tilanteissa gitcreds::gitcreds_set() ei ehkä toimi. Esimerkiksi
## gitcreds::gitcreds_set() ei toimi Linuxissa, kuten on keskusteltu
## osoitteessa https://github.com/r-lib/gitcreds/issues/29. Näissä tilanteissa
## sinun täytyy käyttää vanhaa tapaa eli muokata .Renviron-tiedostoasi
## esimerkiksi tällaisella sisällöllä (huomaa tyhjä rivi lopussa!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Käynnistä sitten R-istuntosi uudelleen.
rstudioapi::restartSession()
## .Renviron-tiedoston muokkaamista ei enää suositella, koska se tallentaa
## henkilökohtaisen GitHub-käyttötokenisi (PAT) pelkkänä tekstinä sen sijaan,
## että käytettäisiin gitcredsin tarjoamaa turvallisempaa tapaa.

## Aja nyt use_github()
usethis::use_github()
## Seuraa mahdollisia ohjeita, kuten tämän komennon ajamista terminaalissa:
## git push --set-upstream origin devel

## Siirry seuraavaan vaiheeseen: pakettisi ydintiedostojen määrittäminen
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Tämä mallipohja on tehty käyttäen https://lcolladotor.github.io/biocthis/
