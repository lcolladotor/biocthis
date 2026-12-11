#' Tidyverse style made Bioconductor-friendly
#'
#' This function uses `styler::tidyverse_style()` and modifies it to make it
#' Bioconductor friendly. The full Bioconductor coding style is described at
#' <https://bioconductor.org/developers/how-to/coding-style/> and it shares
#' many properties with the Tidyverse coding style guide
#' <https://style.tidyverse.org/>. This function defines the `transformers` code
#' that you can then use with other `styler` functions such as
#' `styler::style_pkg()`.
#'
#' The `styler` package seems to be more actively maintained and better
#' performance than `formatR`, though that package can also be useful. This
#' function does not produce an exact Bioconductor coding style, but it gets
#' you close enough! =)
#'
#' For more details on how this function came to be, check
#' <https://github.com/r-lib/styler/issues/636>
#' <https://github.com/Bioconductor/BiocCheck/issues/57>
#' <https://github.com/Bioconductor/bioconductor.org/issues/54>
#'
#'
#' @param indent_by How many spaces of indention should be inserted after
#' operators such as `'('`. Unlike `styler::tidyverse_style()`, the default is
#' 4 to conform with the Bioconductor coding style.
#' @param spaces_around_eq A `logical(1)`. If `TRUE` (the default), keep one
#' space on each side of `=` in named arguments and function definitions, as
#' in the Tidyverse style: `f(a = 1)` and `function(x = 1)`. If `FALSE`,
#' remove those spaces as the Bioconductor coding style asks for at
#' <https://contributions.bioconductor.org/r-code.html#use-of-space>:
#' `f(a=1)` and `function(x=1)`. Note that switching an existing package to
#' `FALSE` changes every named argument the next time you style it.
#' @param ... Other arguments passed to `styler::tidyverse_style()`.
#'
#' @return A `list()` object with the information required by functions in
#' the `transformers` argument in the `styler` package functions such as
#' `styler::style_pkg()`.
#' @export
#' @importFrom styler tidyverse_style
#'
#' @examples
#' \dontrun{
#' ## Run these functions in your package
#' styler::style_pkg(transformers = biocthis::bioc_style())
#' styler::style_dir(usethis::proj_path("dev"), transformers = biocthis::bioc_style())
#' }
#'
#' ## Create an example package for illustrative purposes.
#' ## Note: you do not need to run this for your own package!
#' pkgdir <- biocthis_example_pkg()
#'
#' ## Automatically style the example package
#' styler::style_pkg(pkgdir, transformers = biocthis::bioc_style())
#'
#' ## Use no spaces around = in named arguments, as in f(a=1)
#' styler::style_text(
#'     "f(a = 1, b = 2)",
#'     transformers = biocthis::bioc_style(spaces_around_eq = FALSE)
#' )
bioc_style <- function(indent_by = 4, spaces_around_eq = TRUE, ...) {
    if (!rlang::is_bool(spaces_around_eq)) {
        cli::cli_abort(
            "{.arg spaces_around_eq} must be {.code TRUE} or {.code FALSE}."
        )
    }
    bioc_style <- styler::tidyverse_style(indent_by = indent_by, ...)
    ## Assigning to a rule name that styler no longer uses silently adds a new
    ## rule instead of replacing the existing one, which is what caused
    ## https://github.com/lcolladotor/biocthis/issues/59, reported by
    ## @adityaruplaha. So check that the rules we override still exist. There
    ## are no indention rules at all when the 'scope' argument excludes
    ## indention.
    overridden_rules <- c(
        "update_indention_reference_function_declaration",
        "unindent_function_declaration"
    )
    missing_rules <-
        setdiff(overridden_rules, names(bioc_style$indention))
    if (length(bioc_style$indention) > 0 && length(missing_rules) > 0) {
        cli::cli_abort(c(
            "{.fun styler::tidyverse_style} no longer has the indention
            rule{?s} {.val {missing_rules}} that {.fun biocthis::bioc_style}
            overrides.",
            "i" = "Please report this at
            {.url https://github.com/lcolladotor/biocthis/issues}."
        ))
    }
    ## Bioconductor indents by a fixed amount, so the arguments of a function
    ## declaration are never aligned to the opening parenthesis. Override the
    ## two tidyverse rules that implement that alignment: the first one sets
    ## the reference position for the alignment, the second one resets the
    ## indention of the declaration header to zero for the aligned case.
    bioc_style$indention$update_indention_reference_function_declaration <-
        function(pd_nested) {
            pd_nested
        }
    bioc_style$indention$unindent_function_declaration <-
        function(pd) {
            if (pd$token[1] == "FUNCTION") {
                idx_closing_paren <- which(pd$token == "')'")
                pd$indent[rlang::seq2(2, idx_closing_paren)] <- indent_by
                pd$indent[idx_closing_paren] <- 0L
            }
            pd
        }
    ## Bioconductor uses no spaces around '=' in named arguments and in
    ## function declarations: f(a=1) and function(x=1). This is optional, since
    ## it changes every named argument of packages styled before
    ## (https://github.com/lcolladotor/biocthis/pull/65 by @adityaruplaha).
    ## Run after the tidyverse rules, which add the spaces. There are no space
    ## rules at all when the 'scope' argument excludes spaces.
    if (!spaces_around_eq && length(bioc_style$space) > 0) {
        bioc_style$space$remove_space_around_eq_sub <- function(pd) {
            idx <- which(pd$token %in% c("EQ_SUB", "EQ_FORMALS"))
            pd$spaces[idx - 1L] <- 0L
            ## Keep the space before a comment that follows the '='
            idx <- idx[pd$token[idx + 1L] != "COMMENT"]
            pd$spaces[idx] <- 0L
            pd
        }
    }
    ## styler caches what it has already styled, keyed by the style guide's
    ## name, version, and options. Give bioc_style() its own identity so that
    ## code styled with styler::tidyverse_style(), or with other bioc_style()
    ## options or versions, is styled again instead of being skipped
    bioc_style$style_guide_name <-
        "biocthis::bioc_style@https://github.com/lcolladotor/biocthis"
    bioc_style$style_guide_version <- getNamespaceVersion("biocthis")[[1]]
    bioc_style$more_specs_style_guide$spaces_around_eq <- spaces_around_eq
    bioc_style$more_specs_style_guide$styler_version <-
        getNamespaceVersion("styler")[[1]]
    return(bioc_style)
}
