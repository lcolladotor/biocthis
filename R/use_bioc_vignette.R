#' Create a biocthis-style vignette template
#'
#' This function is very similar to `usethis::use_vignette()` except
#' that it uses a template from `biocthis`. This template includes
#' instructions for citing other packages using `RefManageR`, uses
#' `sessioninfo::session_info()` for displaying the R session information since
#' it includes GitHub installation information and other useful details. The
#' template also includes a section on how to ask for help and required
#' knowledge.
#'
#' Vignettes are long-form guides that show how to use your package with real
#' code, and Bioconductor requires at least one. See
#' <https://contributions.bioconductor.org/docs.html#vignettes> for the
#' Bioconductor guidelines. The template uses `BiocStyle` to format the
#' vignette like other Bioconductor vignettes, and has sections for:
#'
#' * installing your package from Bioconductor,
#' * the knowledge users need and where they can ask for help,
#' * citing your package,
#' * a quick start showing how to use your package, which is the part you
#' will spend the most time on,
#' * reproducibility information, such as the session information, and
#' * the bibliography, using `RefManageR` to cite other packages.
#'
#' Besides creating `vignettes/<name>.Rmd`, this function adds the packages
#' that the template uses (`BiocStyle`, `knitr`, `RefManageR`, `rmarkdown`,
#' `sessioninfo`, and `testthat`) to the `Suggests` field of your
#' `DESCRIPTION` file, sets `VignetteBuilder: knitr`, and adds the files
#' created when rendering the vignette to your `.gitignore` file.
#'
#' @param name Just like in `usethis::use_vignette()`: base for file name to
#' use for new vignette. Should consist only of numbers, letters, _ and -.
#' Lower case is recommended. A common choice is the name of your package.
#' @param title Just like in `usethis::use_vignette()`: the title of the
#' vignette, such as `"Introduction to yourpackage"`.
#'
#' @return This function adds and/or replaces the
#' `vignettes/<name>.Rmd` file in your R package.
#' @export
#' @import usethis
#'
#' @examples
#' \dontrun{
#' ## Run this function in your package
#' pkg <- basename(usethis::proj_get())
#' biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))
#' }
#'
#' ## Create an example package for illustrative purposes.
#' ## Note: you do not need to run this for your own package!
#' pkgdir <- biocthis_example_pkg()
#'
#' ## Create a template vignette file that is Bioconductor-friendly
#' biocthis::use_bioc_vignette("biocthisexample", "Introduction to biocthisexample")
use_bioc_vignette <- function(name, title = name) {
    usethis:::check_vignette_name(name)
    use_package("knitr", "Suggests")
    use_package("BiocStyle", "Suggests")
    use_package("RefManageR", "Suggests")
    use_package("sessioninfo", "Suggests")
    use_package("testthat", "Suggests")
    usethis:::proj_desc_field_update(
        "VignetteBuilder",
        "knitr",
        overwrite = TRUE
    )
    use_git_ignore("inst/doc")
    biocthis_vignette_template("vignette.Rmd", name, title)
    invisible()
}

#' @importFrom fs path
#' @importFrom rlang is_string
#' @importFrom glue glue

biocthis_vignette_template <- function(template, name, title) {
    stopifnot(rlang::is_string(name))
    stopifnot(rlang::is_string(title))
    use_directory("vignettes")
    use_git_ignore(c("vignettes/*.html", "vignettes/*.R"))
    use_package("rmarkdown", "Suggests")
    path <- fs::path("vignettes", usethis:::asciify(name), ext = "Rmd")
    data <- list(
        Package = usethis:::project_name(),
        github_spec = get_github_spec(),
        vignette_title = title,
        braced_vignette_title = glue::glue("{{{title}}}"),
        vignette_name = name
    )
    use_template(
        template,
        save_as = path,
        data = data,
        open = TRUE,
        package = "biocthis"
    )
    path
}
