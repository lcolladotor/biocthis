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
#' By default, the workflow skips the WebAssembly build that R-universe makes
#' for running R in a web browser, since Bioconductor does not build for it.
#' You can also run the workflow manually from the _Actions_ tab of your
#' GitHub repository with the _Run workflow_ button, once the workflow file is
#' in the default branch of your repository.
#'
#' To show the status of the latest run of this workflow in your `README`
#' file, add its badge with
#' `usethis::use_github_actions_badge("r-universe.yml")`, which this function
#' reminds you about. The badge links to the results of this workflow on
#' GitHub, which are for the latest version of your code, unlike the badge from
#' [use_bioc_runiverse_badge()] that shows the results of R-universe for the
#' version that Bioconductor has.
#'
#' This function was added after a contribution by
#' [Francesc Català-Moll (`@xec-cm`)](https://github.com/xec-cm) at
#' <https://github.com/lcolladotor/biocthis/pull/63>.
#'
#' @param skip A `character()` vector with the platforms that R-universe
#' should not build and check your package on. Valid options are `"linux"`,
#' `"macos"`, `"windows"`, and `"wasm"` (case insensitive). `"wasm"` is the
#' WebAssembly build for running R in a web browser, which Bioconductor does
#' not build. Skipping `"macos"` or `"windows"` saves time and GitHub Actions
#' minutes, for example if you already test on them with
#' [use_bioc_github_action()]. Use `character(0)` to build and check on all
#' of them. The `BiocCheck::BiocCheck()` checks always run. This sets the
#' `skip` line of the workflow, which you can also edit directly later on.
#' @inheritParams use_bioc_github_action
#'
#' @return This function adds and/or replaces the
#' `.github/workflows/r-universe.yml` file in your R package.
#' @export
#' @seealso [use_bioc_github_action()], [use_bioc_runiverse_badge()]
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
#'
#' ## Or only check on Linux and run the BiocCheck checks
#' biocthis::use_bioc_runiverse_action(skip = c("macos", "windows", "wasm"))
use_bioc_runiverse_action <- function(
    skip = getOption("biocthis.runiverse_skip", "wasm"),
    cancel_outdated = getOption("biocthis.cancel_outdated", TRUE)
) {
    valid_skip <- c("linux", "macos", "windows", "wasm")
    if (is.null(skip)) {
        skip <- character(0)
    }
    if (!is.character(skip) || anyNA(skip)) {
        cli::cli_abort(c(
            "{.arg skip} must be a character vector with any of
            {.or {.val {valid_skip}}}.",
            "x" = "You supplied {.obj_type_friendly {skip}}."
        ))
    }
    key <- tolower(trimws(skip))
    key <- key[nzchar(key)]
    invalid <- skip[nzchar(trimws(skip))][!key %in% valid_skip]
    if (length(invalid) > 0) {
        cli::cli_abort(c(
            "Invalid {.arg skip} value{?s}: {.val {invalid}}.",
            "i" = "Valid options are {.or {.val {valid_skip}}}."
        ))
    }
    cancel_prefix <- .cancel_prefix(cancel_outdated)

    usethis:::use_dot_github(ignore = TRUE)
    usethis::use_directory(fs::path(".github", "workflows"))
    new <- usethis::use_template(
        "r-universe.yml",
        save_as = fs::path(".github", "workflows", "r-universe.yml"),
        data = list(
            skip = paste(unique(key), collapse = ", "),
            cancel_prefix = cancel_prefix,
            ## whisker would otherwise try to fill in the GitHub Actions
            ## expressions, so pass them as data
            concurrency_group = "${{ github.workflow }}-${{ github.ref }}",
            biocthis_version = as.character(utils::packageVersion("biocthis"))
        ),
        package = "biocthis"
    )

    .ui_bullets(c(
        "*" = "To show the status of this workflow in your README, add its
        badge with:"
    ))
    .ui_code_block('usethis::use_github_actions_badge("r-universe.yml")')
    invisible(new)
}
