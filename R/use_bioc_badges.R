#' Add Bioconductor README badges
#'
#' These functions add markdown text to the `README` to include all or
#' individual badges from the Bioconductor landing page.
#'
#' @details
#' * `use_bioc_badges()`: adds all badges listed below, mimicking the
#' [Bioconductor landing
#' page](https://bioconductor.org/packages/release/bioc/html/biocthis.html),
#' plus the R-universe check status badge
#' * `use_bioc_build_badge()`: badge indicating [Bioconductor build
#' status](https://bioconductor.org/developers/) for either the `devel` or
#' `release` branch
#' * `use_bioc_runiverse_badge()`: badge from the [Bioconductor
#' R-universe](https://bioc.r-universe.dev) with either the status of the
#' latest checks (`"checks"`) or the version it built (`"version"`). These
#' checks run on Linux, macOS, and Windows with R release and devel, using the
#' Bioconductor devel dependencies, and the badge shows the worst result, such
#' as `"WARNING"` if one of them has a warning. You can run the same checks on
#' GitHub with [use_bioc_runiverse_action()]. Note that
#' `usethis::use_r_universe_badge()` uses the R-universe of the GitHub owner
#' of your package, not the Bioconductor one
#' * `use_bioc_support_badge()`: Bioc support site activity in the last 6 months
#' (answered posts / total posts)
#' * `use_bioc_rank_badge()`: ranking by number of downloads
#' * `use_bioc_history_badge()`: how long since the package was first in a
#' released Bioconductor version (or if it is in devel only)
#' * `use_bioc_last_commit_badge()`: time since last commit
#' * `use_bioc_dependencies_badge()`: number of recursive dependencies needed to
#' install the package
#'
#' The badges are added between the `<!-- badges: start -->` and
#' `<!-- badges: end -->` lines of your `README.Rmd` (or `README.md`) file,
#' such as the one created by [use_bioc_readme_rmd()]. If your file doesn't
#' have these lines, `usethis` prints the badge code so you can add it
#' yourself. Remember to update your `README.md` file with
#' `devtools::build_readme()` afterwards.
#'
#' The badge images come from Bioconductor and its R-universe, so they only
#' work once Bioconductor accepts your package. Before then, they appear as
#' broken images. Also, their URLs are for *software* packages: for annotation,
#' experiment data, or workflow packages, edit them to match the badges shown
#' on the Bioconductor landing page of your package.
#'
#' @param which For `use_bioc_build_badge()`, which branch to report the build
#'   status for. Possible values: `"release"` (default) or `"devel"`. For
#'   `use_bioc_runiverse_badge()`, which R-universe badge to use. Possible
#'   values: `"checks"` (default) or `"version"`.
#'
#' @seealso [usethis::use_badge()]
#'
#' @name bioc_badges
#' @examples
#' \dontrun{
#' ## Add all Bioc badges at once
#' use_bioc_badges()
#'
#' ## Add just the Bioc build status badge for devel
#' use_bioc_build_badge("devel")
#'
#' ## Add the version that the Bioconductor R-universe built
#' use_bioc_runiverse_badge("version")
#' }
#' @importFrom glue glue
#' @export
use_bioc_badges <- function() {
    use_bioc_build_badge(which = "release")
    use_bioc_build_badge(which = "devel")
    use_bioc_runiverse_badge(which = "checks")

    use_bioc_rank_badge()
    use_bioc_support_badge()
    use_bioc_history_badge()
    use_bioc_last_commit_badge()
    use_bioc_dependencies_badge()
}

#' @rdname bioc_badges
#' @export
use_bioc_build_badge <- function(which = c("release", "devel")) {
    which <- match.arg(which)

    usethis:::check_is_package("use_bioc_build_badge()")
    pkg <- usethis:::project_name()

    src <-
        glue("http://www.bioconductor.org/shields/build/{which}/bioc/{pkg}.svg")
    href <-
        glue("https://bioconductor.org/checkResults/{which}/bioc-LATEST/{pkg}")

    use_badge(glue("Bioc {which} status"), href, src)
}

#' @rdname bioc_badges
#' @export
use_bioc_runiverse_badge <- function(which = c("checks", "version")) {
    which <- match.arg(which)

    usethis:::check_is_package("use_bioc_runiverse_badge()")
    pkg <- usethis:::project_name()

    src <- glue("https://bioc.r-universe.dev/{pkg}/badges/{which}")
    href <- glue("https://bioc.r-universe.dev/{pkg}")

    use_badge(glue("R-universe {which}"), href, src)
}

#' @rdname bioc_badges
#' @export
use_bioc_support_badge <- function() {
    usethis:::check_is_package("use_bioc_support_badge()")
    pkg <- usethis:::project_name()

    src <- glue("https://bioconductor.org/shields/posts/{pkg}.svg")
    href <- glue("https://support.bioconductor.org/tag/{pkg}")

    use_badge("Bioc support", href, src)
}

#' @rdname bioc_badges
#' @export
use_bioc_rank_badge <- function() {
    usethis:::check_is_package("use_bioc_rank_badge()")
    pkg <- usethis:::project_name()

    src <-
        glue("https://bioconductor.org/shields/downloads/release/{pkg}.svg")
    href <-
        glue("http://bioconductor.org/packages/stats/bioc/{pkg}/")

    use_badge("Bioc downloads rank", href, src)
}

#' @rdname bioc_badges
#' @export
use_bioc_history_badge <- function() {
    usethis:::check_is_package("use_bioc_history_badge()")
    pkg <- usethis:::project_name()

    src <-
        glue("https://bioconductor.org/shields/years-in-bioc/{pkg}.svg")
    href <-
        glue("https://bioconductor.org/packages/release/bioc/html/{pkg}.html#since")

    use_badge("Bioc history", href, src)
}

#' @rdname bioc_badges
#' @export
use_bioc_last_commit_badge <- function() {
    usethis:::check_is_package("use_bioc_last_commit_badge()")
    pkg <- usethis:::project_name()

    src <-
        glue("https://bioconductor.org/shields/lastcommit/devel/bioc/{pkg}.svg")
    href <-
        glue("http://bioconductor.org/checkResults/devel/bioc-LATEST/{pkg}/")

    use_badge("Bioc last commit", href, src)
}

#' @rdname bioc_badges
#' @export
use_bioc_dependencies_badge <- function() {
    usethis:::check_is_package("use_bioc_dependencies_badge()")
    pkg <- usethis:::project_name()

    src <-
        glue("https://bioconductor.org/shields/dependencies/release/{pkg}.svg")
    href <-
        glue("https://bioconductor.org/packages/release/bioc/html/{pkg}.html#since")

    use_badge("Bioc dependencies", href, src)
}
