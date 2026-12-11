#' Create a biocthis-style CITATION template
#'
#' This function is very similar to `usethis::use_citation()` except
#' that it uses a template from `biocthis`. This template can help you get
#' started with a citation file for your Bioconductor package. You can
#' compare the template produced with the one from `usethis::use_citation()`
#' to pick and choose the parts you like best from each.
#'
#' The `inst/CITATION` file controls what `citation("yourpackage")` shows,
#' which is also displayed on the Bioconductor landing page of your package.
#' See <https://contributions.bioconductor.org/citation.html> for the
#' Bioconductor guidelines. The template has two entries:
#'
#' * A `manual` entry for the package itself, which uses the title from your
#' `DESCRIPTION` file, the Bioconductor DOI of your package
#' (`10.18129/B9.bioc.yourpackage`, which Bioconductor creates once your
#' package is accepted), and a note with the GitHub URL and the version of
#' your package.
#' * An `article` entry for a paper describing your package, such as a
#' pre-print on bioRxiv. Its DOI and URL are placeholders (`TODO`) for you to
#' update once you have a paper, or to remove until then.
#'
#' Both entries use the owner of your GitHub repository as the author. Replace
#' it with the actual authors using `person()`, for example
#' `c(person("Jane", "Doe"), person("John", "Smith"))`. You can check the
#' result with `citation("yourpackage")` after installing your package, or
#' with `utils::readCitationFile("inst/CITATION")`.
#'
#' @return This function adds and/or replaces the `inst/CITATION` file in your
#' R package.
#' @export
#' @import usethis
#' @importFrom fs path
#'
#' @examples
#' \dontrun{
#' ## Run this function in your package
#' use_bioc_citation()
#' }
#'
#' ## Create an example package for illustrative purposes.
#' ## Note: you do not need to run this for your own package!
#' pkgdir <- biocthis_example_pkg()
#'
#' ## Create a template CITATION file that is Bioconductor-friendly
#' biocthis::use_bioc_citation()
use_bioc_citation <- function() {
    use_directory("inst")
    repo_spec <- get_github_spec()
    pkg <- usethis:::project_name()
    data <- list(
        Package = pkg,
        ## citation() fails when the title is empty
        Title = .escape_r_string(.proj_desc_field("Title", default = pkg)),
        github_spec = repo_spec,
        github_owner = if (!is.null(repo_spec)) dirname(repo_spec) else ""
    )
    use_template(
        "package-CITATION",
        fs::path("inst", "CITATION"),
        data = data,
        open = TRUE,
        package = "biocthis"
    )
}
