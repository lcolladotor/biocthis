#' Create a biocthis-style README.Rmd file
#'
#' This function is very similar to `usethis::use_readme_rmd()` except that it
#' uses a template from `biocthis`. This template README.Rmd includes
#' information on how to install your Bioconductor package, how to cite it,
#' and thanks the authors of several packages. It was built on top of the
#' original template from `usethis::use_readme_rmd()`.
#'
#' The `README.md` file is the first thing people see in your GitHub
#' repository and on your `pkgdown` documentation website. You edit the
#' `README.Rmd` file, which can include R code, and then create the
#' `README.md` file with `devtools::build_readme()`. The template includes:
#'
#' * A place for badges, which you can add with [use_bioc_badges()] and
#' functions like `usethis::use_lifecycle_badge()`.
#' * Installation instructions with `BiocManager::install()` from
#' Bioconductor, and from GitHub if your package is on GitHub.
#' * An example section, for showing how to use your package.
#' * A citation section, which shows the output of `citation("yourpackage")`
#' (see [use_bioc_citation()]).
#' * A code of conduct section (see [use_bioc_coc()]).
#' * A section crediting the tools used for developing your package.
#'
#' The `README.Rmd` file is added to your `.Rbuildignore` file. If your
#' package uses git, this function also adds a git pre-commit hook that stops
#' you from committing changes to `README.Rmd` without an up-to-date
#' `README.md` file. If you already have a `README.Rmd` file, `usethis` asks
#' you whether to overwrite it.
#'
#' @param open Open the newly created file for editing? Happens in RStudio,
#' if applicable, or via `utils::file.edit()` otherwise. This argument has the
#' same behavior as the `open` argument used in `usethis` functions.
#'
#' @return This function adds and/or replaces the `README.Rmd` file in your
#' R package. It's useful to use `devtools::build_readme()` after running
#' this function or whenever you update the `README.Rmd` file.
#' @export
#' @importFrom rlang is_interactive check_installed
#' @import usethis
#'
#' @examples
#' \dontrun{
#' ## Run this function in your package
#' use_bioc_readme_rmd()
#' }
#'
#' ## Create an example package for illustrative purposes.
#' ## Note: you do not need to run this for your own package!
#' pkgdir <- biocthis_example_pkg(use_git = TRUE)
#'
#' ## Create a template README.Rmd file that is Bioconductor-friendly
#' biocthis::use_bioc_readme_rmd()
use_bioc_readme_rmd <- function(open = rlang::is_interactive()) {
    rlang::check_installed("rmarkdown")
    repo_spec <- get_github_spec()
    data <- list(
        Package = usethis:::project_name(),
        Rmd = TRUE,
        on_github = !is.null(repo_spec),
        github_spec = repo_spec,
        github_owner = if (!is.null(repo_spec)) dirname(repo_spec) else ""
    )
    new <- use_template("package-README", "README.Rmd", data = data, open = open, package = "biocthis", ignore = usethis:::is_package())
    if (!new) {
        return(invisible(FALSE))
    }
    if (usethis:::uses_git()) {
        use_git_hook("pre-commit", usethis:::render_template("readme-rmd-pre-commit.sh"))
    }
    invisible(TRUE)
}
