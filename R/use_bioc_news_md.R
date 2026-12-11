#' Create a biocthis-style NEWS.md file
#'
#' This function is very similar to `usethis::use_news_md()` except that it
#' uses a template from `biocthis`.
#'
#' The `NEWS.md` file describes the changes in each version of your package.
#' Bioconductor uses it to make the release announcements, and users can read
#' it with `utils::news(package = "yourpackage")`. The template has a section
#' for the current version of your package, with the `NEW FEATURES`,
#' `SIGNIFICANT USER-VISIBLE CHANGES`, and `BUG FIXES` headings that
#' Bioconductor recommends. Add a new section at the top every time you
#' change the version of your package. See
#' <https://contributions.bioconductor.org/news.html> for the Bioconductor
#' guidelines.
#'
#' Unlike the original function, `use_bioc_news_md()` does not make git commits.
#' So you won't lose work you didn't save when using this function.
#'
#' @inheritParams use_bioc_readme_rmd
#'
#' @return This function adds and/or replaces the `NEWS.md` file in your
#' R package.
#' @export
#' @importFrom rlang is_interactive
#' @import usethis
#'
#' @examples
#' \dontrun{
#' ## Run this function in your package
#' use_bioc_news_md()
#' }
#'
#' ## Create an example package for illustrative purposes.
#' ## Note: you do not need to run this for your own package!
#' pkgdir <- biocthis_example_pkg()
#'
#' ## Create a template NEWS.md file that is Bioconductor-friendly
#' biocthis::use_bioc_news_md()
use_bioc_news_md <- function(open = rlang::is_interactive()) {
    use_template(
        "NEWS.md",
        data = list(
            Package = usethis:::project_name(),
            Version = usethis:::proj_version()
        ),
        open = open,
        package = "biocthis"
    )
}
