# biocthis 1.25.26

BUG FIXES

* The macOS step of the `use_bioc_github_action()` workflow now sets
`XML_CONFIG` with `$(brew --prefix libxml2)`. Homebrew installs to
`/opt/homebrew` on the Apple Silicon runners that `macOS-latest` now uses,
not `/usr/local`, so the `XML` package failed to build from source whenever no
macOS binary was available, which then blocked installing `BiocCheck`.

# biocthis 1.25.25

SIGNIFICANT USER-VISIBLE CHANGES

* Added Nicholas J. Eagles (@Nick-Eagles) as a contributor (`ctb`). Nick
helps maintain `biocthis`.

# biocthis 1.25.24

MINOR IMPROVEMENTS

* The `use_bioc_github_action()` workflow now sets `R_KEEP_PKG_SOURCE` to
`yes`, as the `r-lib/actions` example workflows do. `R CMD check` then keeps
the source references when it installs your package, so that errors and test
failures point to the lines of your code.

# biocthis 1.25.23

BUG FIXES

* The R package cache in the `use_bioc_github_action()` workflow now uses
`cache-version`: changing it gives you a new, empty cache, as the comments in
the workflow say. Before, the cache key used an input that did not exist, so
changing `cache-version` had no effect, and the cache was never updated after
it was first saved. Now each successful run saves a new cache, and later runs
restore the most recent one.

MINOR IMPROVEMENTS

* Following recent changes to the `r-lib/actions` example workflows, the
`use_bioc_github_action()` workflow now:
    - gives its `GITHUB_TOKEN` read-only access to your repository by default,
    and write access only to the job that deploys your `pkgdown` website.
    - includes the processor type in the R package cache key, so different
    kinds of runners do not share a cache.
    - passes the `CODECOV_TOKEN` GitHub Actions secret to `covr`, since
    Codecov needs an upload token for most repositories. Without that secret,
    `covr` uploads without a token as before.

# biocthis 1.25.22

NEW FEATURES

* The `biocthis`, `biocthis_dev_scripts`, and `biocthis_workshop` vignettes
are now available on the documentation website in all the other languages of
the `dev` scripts: Brazilian Portuguese (`pt_BR`), Catalan (`ca`), Danish
(`da`), Dutch (`nl`), Finnish (`fi`), German (`de`), Italian (`it`), Japanese
(`ja`), Korean (`ko`), Lithuanian (`lt`), Norwegian Nynorsk (`nn`), Persian
(`fa`), Polish (`pl`), Russian (`ru`), Simplified Chinese (`zh_CN`),
Traditional Chinese (`zh_TW`), and Turkish (`tr`). They are at
`articles/<lang>/`, such as `articles/de/`, and each language has its own
section in the *Articles* menu. Like the French translations, they are only on
the website and are not part of the package. These translations were drafted
with AI assistance and have not yet been reviewed by native speakers; please
report any errors on GitHub. The `dev` scripts in each of these languages now
link to the translated guides.

MINOR IMPROVEMENTS

* Every vignette and its translations now link to all the available
languages: English first, then the others in the order of their language
codes. The translations now use consistent terms for "vignette" in Italian
and Catalan, and consistently mark links to pages that are only in English.

# biocthis 1.25.21

NEW FEATURES

* The `biocthis`, `biocthis_dev_scripts`, and `biocthis_workshop` vignettes
are now available in French on the documentation website, at
`articles/fr/`. They are only on the website and are not part of the
package. These translations were drafted with AI assistance and have not yet
been reviewed by a native speaker; please report any errors on GitHub. The
French `dev` scripts from `use_bioc_pkg_templates(lang = "fr")` now link to
the French guide.

# biocthis 1.25.20

SIGNIFICANT USER-VISIBLE CHANGES

* The `dev/03_core_files.R` template script from `use_bioc_pkg_templates()`
now also runs `use_bioc_runiverse_action()` and adds its badge with
`usethis::use_github_actions_badge("r-universe.yml")`, for all languages. The
dev scripts vignettes (English and Spanish) explain how this badge differs from
the R-universe badge from `use_bioc_badges()`.

# biocthis 1.25.19

SIGNIFICANT USER-VISIBLE CHANGES

* `use_bioc_runiverse_action()` now reminds you that you can add a badge for
the results of its workflow on GitHub with
`usethis::use_github_actions_badge("r-universe.yml")`. Unlike the badge from
`use_bioc_runiverse_badge()`, this one is for the latest version of your code
on GitHub. The `README` of `biocthis` now has both badges.

# biocthis 1.25.18

NEW FEATURES

* Added `use_bioc_runiverse_badge()` for the badges from the Bioconductor
R-universe at <https://bioc.r-universe.dev>: the status of its latest checks
on Linux, macOS, and Windows (`"checks"`, the default) or the version it built
(`"version"`). `use_bioc_badges()` now also adds the R-universe checks badge.
Unlike `usethis::use_r_universe_badge()`, which uses the R-universe of the
GitHub owner of your package, these badges use the Bioconductor one.

# biocthis 1.25.17

NEW FEATURES

* `use_bioc_runiverse_action()` has a new `skip` argument for the platforms
that R-universe should not build and check your package on. It skips `"wasm"`
by default, which is the WebAssembly build for running R in a web browser that
Bioconductor does not build. You can change the default with the
`biocthis.runiverse_skip` option, for example to also skip macOS and Windows if
you already test on them with `use_bioc_github_action()`.
* The workflow from `use_bioc_runiverse_action()` can now be run manually with
the _Run workflow_ button in the _Actions_ tab of your GitHub repository, as
the one from `use_bioc_github_action()` already could.
* The workflows from `use_bioc_github_action()` and `use_bioc_runiverse_action()`
now cancel the runs that are still in progress for the same branch or pull
request when you push new commits, since their results would be outdated. This
saves time and GitHub Actions minutes. Use the new `cancel_outdated = FALSE`
argument, or the `biocthis.cancel_outdated` option, to keep all runs.

# biocthis 1.25.16

SIGNIFICANT USER-VISIBLE CHANGES

* `biocthis_example_pkg()` now removes an existing example package with the
same name before creating a new one. This way, vignettes and examples that run
in the same R session always start from a new package, which `R CMD build`
needs to build the vignettes that use the same example package.

DOCUMENTATION

* Added Spanish translations of the "Introduction to biocthis", "Guide to the
biocthis dev scripts", and "Workshop: R/Bioconductor package development with
biocthis" vignettes: `vignette("biocthis_es", package = "biocthis")`,
`vignette("biocthis_dev_scripts_es", package = "biocthis")`, and
`vignette("biocthis_workshop_es", package = "biocthis")`. The Spanish `dev`
scripts from `use_bioc_pkg_templates(lang = "es")` now link to the Spanish
guide. The English vignettes link to their translations, and the documentation
website groups the vignettes by language.
* Translations into the other languages of the `dev` scripts can be added as
articles of the documentation website, without making the package larger. The
`vignettes/articles/README.md` file explains how, and a new test checks that
the translations have the same code as the English vignettes.

# biocthis 1.25.15

DOCUMENTATION

* The `NEWS.md` file now credits contributors by their GitHub username, such
as @xec-cm, so the `pkgdown` documentation website links to their GitHub
profiles. It also names the people who opened the issues and pull requests it mentions.
The vignettes and help pages now show these usernames too, and the developer
notes vignette links people to their GitHub profiles instead of Twitter.

# biocthis 1.25.14

NEW FEATURES

* Added the "Workshop: R/Bioconductor package development with biocthis"
vignette, a plan for teaching a 2-day workshop, with an optional third day,
based on the `dev` scripts from `use_bioc_pkg_templates()`. It follows the
Carpentries style, with learning objectives, live coding, exercises, and show
of hands questions for checking how participants are doing. It also covers
writing R functions with informative errors, warnings, and messages, and
GitHub Actions. This addresses
<https://github.com/lcolladotor/biocthis/issues/51>.

BUG FIXES

* Restored the `RoxygenNote` field of the `DESCRIPTION` file, which was
replaced by mistake in version 1.25.13.

# biocthis 1.25.13

NEW FEATURES

* Added `use_bioc_runiverse_action()`, which creates the
`.github/workflows/r-universe.yml` GitHub Actions workflow. It runs on your
GitHub repository the same build, `R CMD check`, and `BiocCheck` process that
R-universe runs for Bioconductor packages, as suggested by the Bioconductor
contributions guide. It can be used together with the workflow from
`use_bioc_github_action()`. Thanks to Francesc Català-Moll (@xec-cm) for the
idea and the code at <https://github.com/lcolladotor/biocthis/issues/62> and
<https://github.com/lcolladotor/biocthis/pull/63>.

# biocthis 1.25.12

NEW FEATURES

* `bioc_style()` has a new `spaces_around_eq` argument. Use
`bioc_style(spaces_around_eq = FALSE)` to remove the spaces around `=` in named
arguments and function definitions, as in `f(a=1)`, following the
Bioconductor coding style. The default, `TRUE`, keeps the current Tidyverse
spacing, `f(a = 1)`, so packages styled before don't change. Thanks to
Adityarup Laha (@adityaruplaha) for reporting this and for the code at
<https://github.com/lcolladotor/biocthis/issues/64> and
<https://github.com/lcolladotor/biocthis/pull/65>.

BUG FIXES

* `bioc_style()` now has its own name and version in the `styler` cache.
Before, `styler` treated it as `styler::tidyverse_style()`, so it could skip
code that had already been styled with that function or with other
`bioc_style()` options, without applying the Bioconductor rules.

# biocthis 1.25.11

NEW FEATURES

* `use_bioc_pkg_templates()` has a new `lang` argument for creating the `dev`
scripts with comments in one of 19 other languages instead of English (`"en"`,
the default): Brazilian Portuguese (`"pt_BR"`), Catalan (`"ca"`), Danish
(`"da"`), Dutch (`"nl"`), Finnish (`"fi"`), French (`"fr"`), German (`"de"`),
Italian (`"it"`), Japanese (`"ja"`), Korean (`"ko"`), Lithuanian (`"lt"`),
Norwegian Nynorsk (`"nn"`), Persian (`"fa"`), Polish (`"pl"`), Russian
(`"ru"`), Simplified Chinese (`"zh_CN"`), Spanish (`"es"`), Traditional Chinese
(`"zh_TW"`), and Turkish (`"tr"`). These are the languages of the Bioconductor
Code of Conduct translations and of the R translation teams, with the same
codes that R uses. You can also set it with the `biocthis.lang` option. The R code is the same in
every language, which a unit test checks, and Git terms such as commit,
branch, push, and pull request are kept in English. This addresses
<https://github.com/lcolladotor/biocthis/issues/50>.

# biocthis 1.25.10

SIGNIFICANT USER-VISIBLE CHANGES

* Expanded the documentation of `use_bioc_badges()`, `use_bioc_citation()`,
`use_bioc_coc()`, `use_bioc_feature_request_template()`,
`use_bioc_issue_template()`, `use_bioc_news_md()`, `use_bioc_pkgdown_css()`,
`use_bioc_readme_rmd()`, `use_bioc_support()`, `use_bioc_vignette()`, and
`use_tinytest()`, as well as their sections in the main vignette, which now
also covers `use_bioc_coc()` and `use_tinytest()`. The documentation now
explains what each function creates, what is in each template, and what to do
next, without requiring users to read the `usethis` documentation. This
addresses <https://github.com/lcolladotor/biocthis/issues/46>.

BUG FIXES

* The `inst/CITATION` file created by `use_bioc_citation()` now includes the
title of your package. Before, the title was empty, so `citation()` failed
for your package. Its note also no longer repeats the package name at the end
of the GitHub URL, which also affected the `biocthis` citation.
* `use_tinytest()` now adds `tinytest` to the `Suggests` field of your
`DESCRIPTION` file, which `R CMD check` requires since `tests/tinytest.R` uses
it.
* `use_bioc_pkgdown_css()` now adds the `pkgdown` directory to your
`.Rbuildignore` file, which avoids a `R CMD check` NOTE about a non-standard
top-level directory.

# biocthis 1.25.9

NEW FEATURES

* `use_bioc_github_action()` has a new `docker_shiny` argument. With
`use_bioc_github_action(docker = TRUE, docker_shiny = TRUE)`, the `Dockerfile`
is based on the `bioconductor/shiny` image and uses Shiny Server to show the
shiny app from your package on port 3838. You can also set it with the
`biocthis.docker_shiny` option. This addresses
<https://github.com/lcolladotor/biocthis/issues/44> opened by @xec-cm.

BUG FIXES

* The `Dockerfile` created by `use_bioc_github_action(docker = TRUE)` now uses
the `latest` tag of the Bioconductor docker image for the current Bioconductor
release. Before, it used a `release` tag that does not exist, so the docker
image could not be built unless you used `biocdocker = "devel"` or
`biocdocker = "RELEASE_X_Y"`.

# biocthis 1.25.8

NEW FEATURES

* Added the "Guide to the biocthis dev scripts" vignette, which explains each
step of the `dev` scripts created by `use_bioc_pkg_templates()` in detail,
including caveats and things to be aware of. Each script now links to its
section of the guide. This addresses
<https://github.com/lcolladotor/biocthis/issues/45>.

SIGNIFICANT USER-VISIBLE CHANGES

* `dev/01_create_pkg.R` now uses `BiocManager::install()` to install only the
packages you don't have yet, instead of `remotes::install_cran()`, which tried
to install `biocthis` from CRAN. It also installs `BiocCheck` now.
* `dev/03_core_files.R` now runs
`use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)`, since the script
sets up `testthat` and `pkgdown`. Before, these steps of the GitHub Actions
workflow were disabled unless you had set the `biocthis.pkgdown` and
`biocthis.testthat` options.

# biocthis 1.25.7

SIGNIFICANT USER-VISIBLE CHANGES

* Added unit tests for all the exported `biocthis` functions, including the
ones that are Bioconductor-friendly versions of `usethis` functions, following
the recommendations from @malcolmbarrett and @jennybc at
<https://github.com/r-lib/usethis/issues/1856>. A new
test also checks that all the unexported `usethis` and `BiocManager` functions
that `biocthis` uses still exist, and a new GitHub Actions workflow runs the
tests every week with the development version of `usethis`. This addresses
<https://github.com/lcolladotor/biocthis/issues/48>.

BUG FIXES

* `use_bioc_description()` no longer creates empty `URL` and `BugReports`
fields when your package is not on GitHub, and the `BugReports` URL no longer
has a double slash before `issues/`.

# biocthis 1.25.6

SIGNIFICANT USER-VISIBLE CHANGES

* `biocthis` now uses `cli` and `rlang` for its error, warning, and other
messages, following the tidyverse style. Errors now say which function you
called, what was wrong with your input, and what the valid options are. Other
messages match the style of `usethis`, and like `usethis`, they are not shown
when you set `options(usethis.quiet = TRUE)`. This addresses
<https://github.com/lcolladotor/biocthis/issues/47>.

BUG FIXES

* `use_tiny_test()` without a `name` failed with recent versions of `usethis`
because it used an internal `usethis` function that no longer exists. It now
uses the R file open in RStudio or Positron through `rstudioapi`, and gives an
informative error when there is no such file. Also, `use_tiny_test("foo.R")`
now creates `inst/tinytest/test_foo.R` instead of `test_foo.R.R`.

# biocthis 1.25.5

NEW FEATURES

* Added `use_bioc_data_raw()` and `use_bioc_data()`, which are similar to
`usethis::use_data_raw()` and `usethis::use_data()` but follow the Bioconductor
package data guidelines at <https://contributions.bioconductor.org/data.html>.
`use_bioc_data_raw()` creates the script that documents how you created your
data at `inst/scripts/` instead of `data-raw/`, so that it is included in your
package, and explains how to include raw data files at `inst/extdata/`.
`use_bioc_data()` does not set `LazyData: true` in your `DESCRIPTION` file
(it sets it to `false` if it is missing), compresses the data with `"xz"` by
default, and prints a template for documenting your data at `R/data.R` that
includes `@usage data("<object name>")`. This addresses
<https://github.com/lcolladotor/biocthis/issues/55> opened by @lahuuki.
* `biocthis` itself no longer sets `LazyData: true` in its `DESCRIPTION` file.

# biocthis 1.25.4

DOCUMENTATION

* Added the "After a new Bioconductor release" section to the `biocthis`
vignette. It explains that the GitHub Actions workflow created by
`use_bioc_github_action()` adapts to new Bioconductor releases on its own, and
what you might still want to do, such as syncing a release branch. This
addresses <https://github.com/lcolladotor/biocthis/issues/56> opened by Kasper
Daniel Hansen (@kasperdanielhansen).
* The `.github/workflows/check-bioc.yml` file created by
`use_bioc_github_action()` now says which version of `biocthis` created it, so
you can check the `biocthis` NEWS for updates to the workflow since then.

# biocthis 1.25.3

NEW FEATURES

* `use_bioc_github_action()` gained the `os` argument for choosing which
operating systems to run `R CMD check` on. By default, these are `"linux"`,
`"macOS"`, and `"windows"`. This sets the new `check_os` environment variable
at the top of the `.github/workflows/check-bioc.yml` file, which you can also
edit directly, such as `check_os: 'linux'` to only test on Linux. You can set
your default with `options("biocthis.os" = c("linux", "macOS"))`. This
addresses <https://github.com/lcolladotor/biocthis/issues/57> opened by Kasper
Daniel Hansen (@kasperdanielhansen).
* The `.github/workflows/check-bioc.yml` file created by
`use_bioc_github_action()` can now be run manually with the "Run workflow"
button in the "Actions" tab of your GitHub repository. You can then choose the
operating systems to test on for that run only, which by default are Linux,
macOS, and Windows. This is useful if you only test on Linux most of the time
and want to test on all operating systems once in a while. GitHub only shows
this button once the workflow file is in the default branch of your repository.

# biocthis 1.25.2

BUG FIXES

* @adityaruplaha fixed `bioc_style()` as noted at
<https://github.com/lcolladotor/biocthis/pull/60>. This fixes Bioconductor-style
indentation: the arguments of function declarations are now indented by
`indent_by` spaces (4 by default) instead of 6, which `BiocCheck` flagged since
6 is not a multiple of 4. See
<https://github.com/lcolladotor/biocthis/issues/59> for more details.
* `bioc_style()` now checks that the `styler` indention rules it overrides
still exist, so a future renaming of these rules in `styler` results in an
error instead of silently producing the wrong indentation. Added unit tests
for `bioc_style()`.

# biocthis 1.25.1

SIGNIFICANT USER-VISIBLE CHANGES

* `use_bioc_github_action()` now uses GitHub Actions versions that run on
Node.js 24, since Node.js 20 is deprecated on GitHub Actions runners
<https://github.blog/changelog/2025-09-19-deprecation-of-node-20-on-github-actions-runners/>.
Specifically: `actions/checkout@v7` (was `v3`), `actions/cache@v6` (was `v4`),
`actions/upload-artifact@v7` (was `master`, which still used Node.js 12),
`JamesIves/github-pages-deploy-action@v4` (was `releases/v4`),
`docker/setup-qemu-action@v4`, `docker/setup-buildx-action@v4`,
`docker/login-action@v4` (were `v2`), and `docker/build-push-action@v7` (was
`v4`). Re-run `use_bioc_github_action()` to update your
`.github/workflows/check-bioc.yml` file.

# biocthis 1.23.1

BUG FIXES

* Fixed a bug about the regex related to r-universe. Thanks to @jan-spr
<https://github.com/lcolladotor/biocthis/pull/61>. Reviewed by @nick-eagles.

# biocthis 1.17.4

NEW FEATURES

* `use_bioc_github_action()` now creates a `.github/workflows/bioc-check.yml`
file that has the option `'bioc_version'` set to `"bioc-release"` by default. It
can also take the values `"bioc-devel"` or a specific Bioconductor version number
in the `X.YY` format such as `"3.20"`. This updated GitHub Actions workflow aims
to be as static as possible across Bioconductor release versions. Meaning that 
in the future you won't need to use `use_bioc_github_action()` again to update
the GHA workflow after every Bioconductor release. This was motivated by the
"dynamic matrix generation" documentation available at 
<https://runs-on.com/github-actions/the-matrix-strategy/#dynamic-matrix-generation>.
For a detailed explanation of the changes in this version, check the LIBD
RStats club presentation "[2025-03-21] biocthis v1.17.4 updated GitHub Actions
workflow". The video is available at
<https://www.youtube.com/watch?v=bzzPBt3Mz0A> and the notes at
<https://docs.google.com/document/d/1z8xkC_3kAsGlpF_UyM9YfV-08o1lTer7xoBz2lQ1IjY/edit?usp=sharing>.

# biocthis 1.17.3

SIGNIFICANT USER-VISIBLE CHANGES

* `use_bioc_github_action()` now uses simpler code for caching R packages
across GitHub Action runs. This code won't need to be updated across versions,
meaning that it'll be easier to update the `.github/workflows/check-bioc.yml`
file across Bioconductor versions. Also, @gaborcsardi's recent commit to
`r-lib/actions` as noted at 
<https://github.com/r-lib/actions/issues/912#issuecomment-2667950006> gave me a 
hint on how to simplify code across macOS/winOS and linux for the caching of R 
packages. Also, note that thanks to @Bisaloo's commit
<https://github.com/r-lib/remotes/commit/0e4e23051041d9f1b15a5ab796defec31af6190d>
we will soon be able to re-enable automatic installation of linux system
dependencies thanks to `remotes::system_requirements("ubuntu", "24.04")` being
supported in the near future. Finally, we no longer need to specify RSPM
although there are detailed instructions at 
<https://packagemanager.posit.co/client/#/repos/bioconductor/setup> on how to
do so.

# biocthis 1.17.2

SIGNIFICANT USER-VISIBLE CHANGES

* `use_bioc_description()` now has `report_bioc` set to `FALSE` by
default to match the Bioconductor guidelines listed at 
<https://contributions.bioconductor.org/description.html#description-bugreport>.
This was brought up by @mireia-bioinfo in a December 2024 package review at
<https://github.com/Bioconductor/Contributions/issues/3503#issuecomment-2551233199>.
* Similarly, `use_bioc_pkg_templates()` now adds the `dev/` directory to the
main `.gitignore` file. This was also brought up in the same package review.
* `use_bioc_vignette()` no longer creates a `vignettes/.gitignore` file. The
rendered `.R` and `.html` files are instead ignored on the package main
`.gitignore` file. This complies with the request from that same package review
while also keeping in line with the behavior from `usethis::use_vignette()`
<https://github.com/r-lib/usethis/blob/a653d6e05f9172772cea1055f8415cda2f26de69/R/vignette.R#L11-L12>.
* `use_bioc_vignette()`'s template no longer tracks how much time was used
to render the vignette, nor shows the code used for obtaining the .R file with
`knit(tangle = TRUE)`, nor the date the vignette was generated. This was also
brought up in the same package review from December 2024, as well as in a second
one from October 2024 by @LiNk-NY at
<https://github.com/Bioconductor/Contributions/issues/3501#issuecomment-2408081535>.

# biocthis 1.17.1

SIGNIFICANT USER-VISIBLE CHANGES

* `use_bioc_github_action()` now uses the `actions/cache@v4` instead of `v3`.

# biocthis 1.11.3

BUG FIXES

* Fixed internal code on `use_bioc_news_md()`, `use_bioc_readme_rmd()`, and
`use_bioc_vignette()` after `usethis` changed some of their un-exported
functions that `biocthis` relies on.

# biocthis 1.11.2

BUG FIXES

* Ignore `remotes::system_requirements("ubuntu", "20.04")` for now since that
leads to a JSON error. See https://github.com/lcolladotor/biocthis/issues/41
opened by @boyiguo1 but also https://github.com/LieberInstitute/spatialLIBD/commit/edc8b72505af097895dcbf35887df28da8122e3c.

# biocthis 1.11.1

BUG FIXES

* Resolved https://github.com/lcolladotor/biocthis/issues/40 reported by @lmweber
with help from @bschilder and @LiNk-NY noted at
https://github.com/neurogenomics/rworkflows/issues/58. Basically, there's
no longer a need to explicitly list the AnVIL repositories to benefit
from those gains.

# biocthis 1.9.2

BUG FIXES

* `use_bioc_github_action()` now properly works again when `docker = TRUE`.
Behind the scenes, this function now uses `docker/build-docker-action@v4`
instead of the deprecated `docker/build-docker-action@v1`. These updates were
tested at https://github.com/lcolladotor/ExampleBiocWorkshop2023.

# biocthis 1.7.0

NEW FEATURES

* `use_bioc_pkgdown_css()`: helps you style your `pkgdown` website with
Bioconductor colors. See https://github.com/lcolladotor/biocthis/issues/34 by @kevinrue
for details.
* `use_bioc_badges()`: helps you list all the Bioconductor badges (for
software packages). See https://github.com/lcolladotor/biocthis/pull/35 by @milanmlft
for details.
* `use_bioc_feature_request_template()`: creates a feature request template for
your GitHub repository. See https://github.com/lcolladotor/biocthis/pull/33 by @LiNk-NY
for details. `use_bioc_issue_template()` and `use_bioc_support()` were also updated
to be more Bioconductor-centric.
* `use_tinytest()` adds support for `tinytest`. See 
https://github.com/lcolladotor/biocthis/pull/32 by @LiNk-NY for details.

BUG FIXES

* Fixed `pkgdown` website creation. See 
https://github.com/lcolladotor/biocthis/issues/29 by @bschilder for details.
This is also tangentially related to
https://github.com/lcolladotor/biocthis/issues/31 by @lmweber.
* Fixed usage of `r-lib/actions`. We now use `v2`. See
https://github.com/lcolladotor/biocthis/issues/36 by @vjcitn,
https://github.com/lcolladotor/biocthis/pull/37 by @zeehio, and 
https://github.com/r-lib/actions/issues/639 by @bschilder for more.
* Thanks to everyone who contributed pull requests and GitHub issues!


# biocthis 1.3.8

SIGNIFICANT USER-VISIBLE CHANGES

* `use_bioc_github_action()` has been updated to match as much as possible
the changes in `r-lib/actions` up to the latest commit
https://github.com/r-lib/actions/commit/630f4c9d8b813f45d0327a2fc20eb264fd518450.

# biocthis 1.3.4

NEW FEATURES

* `use_bioc_github_action()` is now more robust in preventing `tcltk` errors
thanks to this pull request by Ben Laufer (@ben-laufer)
https://github.com/lcolladotor/biocthis/pull/19.

# biocthis 1.3.2

NEW FEATURES

* `use_bioc_github_action()` now uses the AnVIL-powered package binaries, which
greatly speed up the dependency installation steps in the docker (Linux) GitHub
Actions builds. Details are available in Nitesh Turaga's (@nturaga) BioC2021 slides
https://github.com/nturaga/bioc2021-bioconductor-binaries.

# biocthis 1.1.10

NEW FEATURES

* Added the function `use_bioc_coc()` as requested by Luke Zappia (@lazappi) et al.

# biocthis 1.1.9

NEW FEATURES

* Now `use_bioc_github_action()` has a `docker` argument which controls whether
to build a docker image at the end of the GHA workflow (only on Linux) as
requested by Kévin Rue-Albrecht (@kevinrue).

# biocthis 1.1.7

BUG FIXES

* Switch to match usethis 2.0.1 which changed a lot of the internal code in
`biocthis`.

# biocthis 1.1.4

NEW FEATURES

* Switched from `knitcitations` to `RefManageR` given the discussion at
<https://github.com/cboettig/knitcitations/issues/107>.

# biocthis 1.1.3

BUG FIXES

* Updated to use usethis version 2.0.0 or newer. Check the following
for more information on usethis changes:
<https://twitter.com/JennyBryan/status/1337858543404285952?s=20>.

# biocthis 0.99.0

NEW FEATURES

* Added a `NEWS.md` file to track changes to the package.
* Added `bioc_style()` which provides a partial Bioconductor coding style
compatible with `styler`.
* Added `usethis`-style functions `use_bioc_citation()`,
`use_bioc_description()`, `use_bioc_github_action()`,
`use_bioc_issue_template()`, `use_bioc_news_md()`, `use_bioc_pkg_templates()`,
`use_bioc_readme_rmd()`, `use_bioc_support()` and `use_bioc_vignette()`. These
functions provide Bioconductor-friendly alternatives to several functions
in the `usethis` package.
* `use_bioc_github_action()` allows you to use a Bioconductor-friendly
GitHub Actions workflow for checking your Bioconductor package (or one that
depends on Bioconductor packages). Check the vignettes for details on its
features as well as the developer notes.
