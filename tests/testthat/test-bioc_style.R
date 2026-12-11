styler::cache_deactivate(verbose = FALSE)

style_with <- function(text, ...) {
    as.character(styler::style_text(text, transformers = bioc_style(...)))
}

## Number of leading spaces of each line
leading_spaces <- function(x) {
    nchar(x) - nchar(sub("^ +", "", x))
}

test_that("bioc_style() replaces styler indention rules, not adds", {
    ## https://github.com/lcolladotor/biocthis/issues/59 happened because
    ## bioc_style() assigned to a rule name that styler had renamed, so a new
    ## rule was appended next to the original one.
    expect_identical(
        names(bioc_style()$indention),
        names(styler::tidyverse_style()$indention)
    )
})

test_that("bioc_style() indents function declaration arguments by 4", {
    ## Reprex from https://github.com/lcolladotor/biocthis/issues/59
    expect_identical(
        style_with("shortFn <- function(a,\n    b) {\n    NULL\n}"),
        c("shortFn <- function(", "    a,", "    b", ") {", "    NULL", "}")
    )

    ## Functions inside calls, such as S4 methods or lapply()
    res <- style_with(paste0(
        "setMethod(\"show\", \"Foo\", function(object,\n    ...) {\n",
        "    cat(\"hi\")\n})"
    ))
    expect_true(all(leading_spaces(res) %% 4 == 0))
    res <- style_with("res <- lapply(x, function(i,\n    j) {\n    i + j\n})")
    expect_true(all(leading_spaces(res) %% 4 == 0))
})

test_that("bioc_style() uses indent_by for function declaration arguments", {
    input <- "shortFn <- function(a,\n    b) {\n    NULL\n}"
    expect_identical(
        style_with(input, indent_by = 2),
        c("shortFn <- function(", "  a,", "  b", ") {", "  NULL", "}")
    )
    expect_identical(
        style_with(input, indent_by = 8),
        c(
            "shortFn <- function(", "        a,", "        b", ") {",
            "        NULL", "}"
        )
    )
})

test_that("bioc_style() works with scopes that exclude indention", {
    expect_no_error(bioc_style(scope = "spaces"))
    expect_no_error(bioc_style(scope = "none"))
})

test_that("bioc_style() errors if styler renames the rules it overrides", {
    original <- styler::tidyverse_style
    renamed <- function(...) {
        style <- original(...)
        names(style$indention)[
            names(style$indention) == "unindent_function_declaration"
        ] <- "renamed_rule"
        style
    }
    local_mocked_bindings(tidyverse_style = renamed, .package = "styler")
    expect_error(
        bioc_style(),
        "unindent_function_declaration",
        class = "rlang_error"
    )
})

test_that("bioc_style() removes spaces around = in named arguments", {
    expect_identical(style_with("f(a = 1, b=2)"), "f(a=1, b=2)")
    expect_identical(
        style_with("g <- function(x = 1, y = 2) x"),
        "g <- function(x=1, y=2) x"
    )
    ## Other operators keep their spaces
    expect_identical(style_with("f(a = b == c)"), "f(a=b == c)")
    ## A comment after the = keeps its space
    expect_identical(
        style_with("f(a = # comment\n    1)"),
        c("f(", "    a= # comment", "        1", ")")
    )
})

test_that("bioc_style() leaves spaces alone when the scope excludes them", {
    expect_identical(style_with("f(a = 1)", scope = "none"), "f(a = 1)")
})
