## Gik du glip af det forrige trin? Det om at opsætte Git og GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ***************************************************
## Opsæt kernefilerne i din Bioconductor-venlige pakke
## ***************************************************

## En detaljeret forklaring af hvert trin i dette script (på engelsk) findes på
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Rediger din pakkes DESCRIPTION-fil
## Se https://r-pkgs.org/description.html for detaljer
## samt http://contributions.bioconductor.org/description.html

## Se https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## for et eksempel.

## Du bør som minimum ændre versionen til 0.99.0 (eller lavere), da det er
## det versionsnummer, du skal bruge hos Bioconductor.

## Du bør også tilføje feltet biocViews, for eksempel:
## biocViews: Software

## Mange Bioconductor-pakker bruger følgende licens:
## license: Artistic-2.0

## Du vil måske også tilføje feltet Date, som bruges, når pakkens
## citationsoplysninger oprettes. Brug formatet ÅÅÅÅ-MM-DD. For eksempel:
## Date: 2020-04-29

## Denne funktion sætter alle disse standardværdier for dig
biocthis::use_bioc_description()
## Du skal dog stadig redigere dele af den manuelt
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Opret din README.Rmd-fil
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Ret den til efter behov. Du vil måske også installere din pakke med
## devtools::build() eller med RStudios tastaturgenvej:
## macOS: command + shift + B
## Windows: control + shift + B

## Klik på knappen `knit` i din README.Rmd-fil for at oprette
## README.md-filen.

## Tilføj en NEWS.md-fil
## Se http://bioconductor.org/developers/package-guidelines/#news for flere
## detaljer om NEWS-filer hos Bioconductor.
biocthis::use_bioc_news_md()

## Tilføj oplysninger til brugere og bidragydere
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Tilføj badges til din README.Rmd-fil
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## BEMÆRK: Hvis din Bioconductor-pakke er en eksperimentdata-, annotations-
## eller workflow-pakke, skal du rette det badge, der bliver lavet!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Aktivér tests
usethis::use_testthat()
usethis::use_test("example_test") ## Du skal have mindst én test for at køre covr
usethis::use_coverage()

## Knit din README.Rmd-fil igen for at opdatere din README.md-fil
devtools::build_readme()

## Tilføj en skabelon til en vignette. Dens titel er på engelsk, da
## dokumentationen til Bioconductor-pakker er på engelsk.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Hvis din pakke skal indeholde data, så læs først Bioconductors retningslinjer
## på https://contributions.bioconductor.org/data.html. Opret derefter et script
## i inst/scripts/, der dokumenterer, hvordan du har lavet dine data, og som til
## sidst gemmer dem i data/ uden at sætte LazyData: true i din DESCRIPTION-fil:
# biocthis::use_bioc_data_raw("my_data")

## Tilføj et Bioconductor-venligt GitHub Actions-workflow, der tjekker din
## pakke. Det aktiverer trinene for pkgdown og testthat, der passer til resten
## af dette script.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Du skal gå til https://github.com/{{github_spec_lowercase}}/settings/actions
## og aktivere:
## > Workflow permissions > Read and write permissions
## Klik derefter på "Save", før du kan fortsætte med instruktionerne i dette
## script.

## biocthis::use_bioc_github_action() har argumenter til alle disse muligheder,
## men hvis du ikke brugte dem, og:
## * din pakke ikke har testthat-tests, så brug: has_testthat = 'false'
## * du ikke vil køre covr-trinnet, så brug: run_covr = 'false'
## * du ikke vil bruge pkgdown, så brug: run_pkgdown = 'false'
## * du ikke vil bygge et docker-image, så brug: run_docker = 'false'
## * du kun vil teste på nogle styresystemer, så ret check_os, for eksempel:
##   check_os = 'linux' (standard er 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Opsæt din globale git-konfiguration
usethis::edit_git_config()
## Brug de oplysninger, der passer til din GitHub-konto
## Eksempel på indhold (indrykning med 4 mellemrum):
# [user]
#     name = Dit Fulde Navn
#     email = din.email@et.sted.dk
#

## Opsæt din css-fil til pkgdown
biocthis::use_bioc_pkgdown_css()

## Installer din pakke lokalt, før du bygger dokumentationswebsitet
devtools::install()

## ************************* ADVARSEL START ********************************
## ADVARSEL: Lav et git commit, før du kører den næste funktion!
## Ellers kan du miste dit arbejde!!!
## ************************* ADVARSEL SLUT *********************************
##
## Udgiv med pkgdown mindst én gang lokalt, så de automatiske opdateringer fra
## GitHub Actions virker. Det opretter branchen gh-pages i dit
## GitHub-repository på en måde, så pkgdown kan genkende den og bruge den
## senere.
pkgdown::deploy_to_branch() ## Læs ADVARSLEN ovenfor, før du kører dette!

## For flere detaljer om pakkeudvikling, se:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Videre til næste trin: opdatering af din pakkes kode før et "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Denne skabelon blev lavet med https://lcolladotor.github.io/biocthis/
