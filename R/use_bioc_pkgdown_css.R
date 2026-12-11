#' Create a css with Bioconductor colors for pkgdown
#'
#' This function creates the `pkgdown/extra.css` file with Bioconductor-style
#' colors that will make your `pkgdown` documentation websites much cooler ^_^.
#'
#' `pkgdown` (<https://pkgdown.r-lib.org/>) creates a documentation website for
#' your package. When it builds your website, it automatically uses the
#' `pkgdown/extra.css` file if it exists, so you don't need to change anything
#' else. This file uses the Bioconductor colors for the navigation bar, the
#' headings, and the buttons for copying code. It was written for the default
#' Bootstrap 3 template of `pkgdown`, so if you use Bootstrap 5
#' (`template: bootstrap: 5` in your `_pkgdown.yml` file), some colors might
#' not apply. The `pkgdown` directory is added to your `.Rbuildignore` file.
#'
#' For more details on how this function came to be, check
#' <https://github.com/lcolladotor/biocthis/issues/34> by
#' [Kevin Rue-Albrecht (`@kevinrue`)](https://github.com/kevinrue).
#'
#' @return This function adds and/or replaces the `pkgdown/extra.css` file in
#' your R package.
#' @export
#' @import usethis
#' @importFrom fs path
#'
#' @examples
#' \dontrun{
#' ## Run this function in your package
#' use_bioc_support()
#' }
#'
#' ## Create an example package for illustrative purposes.
#' ## Note: you do not need to run this for your own package!
#' pkgdir <- biocthis_example_pkg()
#'
#' ## Create a css file to style your pkgdown website in Bioconductor colors
#' biocthis::use_bioc_pkgdown_css()
use_bioc_pkgdown_css <- function() {
    use_directory("pkgdown", ignore = usethis:::is_package())
    use_template("bioc-pkgdown-extra.css", fs::path("pkgdown", "extra.css"),
        package = "biocthis"
    )
}
