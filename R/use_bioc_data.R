#' Create a Bioconductor-friendly script for preparing package data
#'
#' This function is very similar to `usethis::use_data_raw()` except that it
#' follows the Bioconductor package data guidelines described at
#' <https://contributions.bioconductor.org/data.html>. Instead of creating a
#' script at `data-raw/`, which is excluded from your package, it creates it at
#' `inst/scripts/` so that the code you used to create your data is included
#' in your package, as preferred by Bioconductor. The template script also
#' explains how to include raw data files at `inst/extdata/` and ends by
#' calling [use_bioc_data()].
#'
#' @param name A `character(1)` with the name of the dataset you will create.
#' It is used for the name of the script, such as `inst/scripts/DATASET.R`.
#' @inheritParams use_bioc_readme_rmd
#'
#' @return This function adds the `inst/scripts/<name>.R` file to your R
#' package.
#' @export
#' @importFrom rlang is_interactive
#' @import usethis
#' @seealso [use_bioc_data()]
#'
#' @examples
#' \dontrun{
#' ## Run this function in your package
#' use_bioc_data_raw("my_data")
#' }
#'
#' ## Create an example package for illustrative purposes.
#' ## Note: you do not need to run this for your own package!
#' pkgdir <- biocthis_example_pkg()
#'
#' ## Create a template script for preparing your data
#' biocthis::use_bioc_data_raw("my_data")
use_bioc_data_raw <- function(
    name = "DATASET",
    open = rlang::is_interactive()
) {
    if (!is.character(name) || length(name) != 1 || is.na(name) ||
        make.names(name) != name) {
        stop(
            "'name' should be a valid R object name, such as 'my_data'.",
            call. = FALSE
        )
    }
    save_as <- file.path("inst", "scripts", paste0(name, ".R"))
    usethis::use_directory(file.path("inst", "scripts"))
    new <- usethis::use_template(
        "bioc-data-prep.R",
        save_as = save_as,
        data = list(name = name, package = usethis:::project_name()),
        open = open,
        package = "biocthis"
    )
    usethis::ui_todo(paste(
        "Finish writing the data preparation script at",
        "{usethis::ui_path(save_as)}."
    ))
    usethis::ui_todo(paste(
        "Save any raw data files you want to include at",
        "{usethis::ui_path('inst/extdata')}."
    ))
    invisible(new)
}

#' Save package data following Bioconductor guidelines
#'
#' This function is very similar to `usethis::use_data()` and saves R objects
#' at `data/<object name>.rda`, or at `R/sysdata.rda` when `internal = TRUE`.
#' Unlike `usethis::use_data()`, it follows the Bioconductor package data
#' guidelines described at <https://contributions.bioconductor.org/data.html>:
#'
#' * It does not set `LazyData: true` in your `DESCRIPTION` file, which
#' Bioconductor discourages and `BiocCheck` flags. If your `DESCRIPTION` does
#' not have a `LazyData` field, it sets it to `false`. If it is already
#' `true`, you will get a message suggesting to change it.
#' * It compresses the data with `"xz"` by default, which typically creates
#' smaller files.
#' * It prints a template for documenting each dataset at `R/data.R` that
#' includes `@usage data("<object name>")` as recommended by Bioconductor
#' since your users will need to use `data()` to load your data. In interactive
#' sessions, this template is also copied to your clipboard.
#'
#' Use [use_bioc_data_raw()] to create a script for preparing your data.
#'
#' @inheritParams usethis::use_data
#' @param compress A `character(1)` or `logical(1)` passed to `base::save()`.
#' Unlike `usethis::use_data()`, the default is `"xz"`.
#'
#' @return This function saves the objects in `...` to your R package.
#' @export
#' @import usethis
#' @seealso [use_bioc_data_raw()]
#'
#' @examples
#' \dontrun{
#' ## Run this function in your package
#' my_data <- data.frame(x = 1:3)
#' use_bioc_data(my_data)
#' }
#'
#' ## Create an example package for illustrative purposes.
#' ## Note: you do not need to run this for your own package!
#' pkgdir <- biocthis_example_pkg()
#'
#' ## Save some example data
#' my_data <- data.frame(x = 1:3)
#' biocthis::use_bioc_data(my_data)
use_bioc_data <- function(
    ...,
    internal = FALSE,
    overwrite = FALSE,
    compress = "xz",
    version = 3,
    ascii = FALSE
) {
    objs <- vapply(
        as.list(substitute(list(...)))[-1],
        deparse,
        character(1)
    )

    ## usethis::use_data() only sets 'LazyData: true' when DESCRIPTION has no
    ## 'LazyData' field, so set it to 'false' first
    if (!internal) {
        .bioc_lazydata()
    }

    ## Call usethis::use_data() from the caller's environment so that it
    ## can find the objects in '...'
    call <- match.call(expand.dots = TRUE)
    call[[1]] <- quote(usethis::use_data)
    call$internal <- internal
    call$overwrite <- overwrite
    call$compress <- compress
    call$version <- version
    call$ascii <- ascii
    eval(call, parent.frame())

    if (!internal) {
        usethis::ui_todo(
            "Document your data at {usethis::ui_path('R/data.R')}. For example:"
        )
        usethis::ui_code_block(
            .bioc_data_doc(objs, usethis:::project_name())
        )
    }
    invisible()
}

## Make sure that 'LazyData' is not 'true' in the DESCRIPTION file
.bioc_lazydata <- function() {
    desc <- read.dcf(usethis::proj_path("DESCRIPTION"))
    if (!"LazyData" %in% colnames(desc)) {
        usethis:::proj_desc_field_update("LazyData", "false")
        usethis::ui_info(
            "Bioconductor discourages {usethis::ui_field('LazyData')}: true."
        )
    } else if (tolower(trimws(desc[1, "LazyData"])) %in% c("true", "yes")) {
        usethis::ui_oops(paste(
            "Bioconductor discourages {usethis::ui_field('LazyData')}: true",
            "and BiocCheck will flag it. Consider setting it to false in",
            "{usethis::ui_path('DESCRIPTION')}."
        ))
    }
    invisible()
}

## Template for documenting datasets at R/data.R
.bioc_data_doc <- function(objs, package) {
    unlist(lapply(objs, function(obj) {
        c(
            paste("#' TITLE OF", obj),
            "#'",
            paste0(
                "#' DESCRIPTION OF ", obj, ". Created with the code at ",
                "inst/scripts/", obj, ".R."
            ),
            "#'",
            paste(
                "#' @format DESCRIBE THE FORMAT, SUCH AS THE CLASS,",
                "DIMENSIONS, AND COLUMNS"
            ),
            "#' @source DESCRIBE WHERE THE DATA CAME FROM",
            paste0("#' @usage data(\"", obj, "\")"),
            "#' @examples",
            paste0("#' data(\"", obj, "\", package = \"", package, "\")"),
            paste0("#' ", obj),
            paste0("\"", obj, "\""),
            ""
        )
    }))
}
