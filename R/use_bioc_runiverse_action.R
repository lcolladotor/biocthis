#' Create a GitHub Actions workflow that runs the R-universe checks
#'
#' This function creates the `.github/workflows/r-universe.yml` GitHub Actions
#' workflow, which runs on your own GitHub repository the same build,
#' `R CMD check`, and `BiocCheck::BiocCheck()` process that R-universe runs for
#' Bioconductor packages, without publishing your package to R-universe. The
#' Bioconductor contributions guide
#' (<https://contributions.bioconductor.org/build-check-bioccheck.html>)
#' suggests this workflow for checking your package in an environment that
#' mimics the one used for reviewing new package submissions.
#'
#' The workflow runs every time you push to GitHub and on pull requests, using
#' the Bioconductor devel dependencies from <https://bioc.r-universe.dev>. It
#' calls the reusable workflow maintained by R-universe, so you get their
#' updates without having to edit your file. For more details, check
#' <https://docs.r-universe.dev/bioconductor/index.html#testing-the-build-in-your-own-ci>.
#'
#' This workflow is complementary to the one from [use_bioc_github_action()],
#' which you can configure to test on Linux, macOS, and Windows with either
#' Bioconductor release or devel, and to compute your test coverage, build
#' your documentation website, and build a Docker image. Both workflows can be
#' used in the same repository since they are saved in different files. Make
#' sure that GitHub Actions are enabled in the settings of your repository.
#'
#' This function was added after a contribution by
#' [Francesc Català-Moll (`@xec-cm`)](https://github.com/xec-cm) at
#' <https://github.com/lcolladotor/biocthis/pull/63>.
#'
#' @return This function adds and/or replaces the
#' `.github/workflows/r-universe.yml` file in your R package.
#' @export
#' @seealso [use_bioc_github_action()]
#'
#' @examples
#' \dontrun{
#' ## Run this function in your package
#' biocthis::use_bioc_runiverse_action()
#' }
#'
#' ## Create an example package for illustrative purposes.
#' ## Note: you do not need to run this for your own package!
#' pkgdir <- biocthis_example_pkg()
#'
#' ## Create a GitHub Actions workflow that runs the R-universe checks
#' biocthis::use_bioc_runiverse_action()
use_bioc_runiverse_action <- function() {
    usethis:::use_dot_github(ignore = TRUE)
    usethis::use_directory(fs::path(".github", "workflows"))
    usethis::use_template(
        "r-universe.yml",
        save_as = fs::path(".github", "workflows", "r-universe.yml"),
        data = list(
            biocthis_version = as.character(utils::packageVersion("biocthis"))
        ),
        package = "biocthis"
    )
}
