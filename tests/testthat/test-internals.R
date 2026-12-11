## biocthis uses some functions that are not exported by usethis and
## BiocManager, which can change without notice. These tests let us know right
## away when one of them is removed or renamed, as recommended at
## https://github.com/r-lib/usethis/issues/1856. See
## https://github.com/lcolladotor/biocthis/issues/48

## Find all the pkg:::fun calls in an R object, such as a function
triple_colon_calls <- function(x) {
    if (is.function(x)) {
        return(c(
            triple_colon_calls(formals(x)),
            triple_colon_calls(body(x))
        ))
    }
    if (is.call(x)) {
        if (identical(x[[1]], as.name(":::"))) {
            return(paste0(as.character(x[[2]]), ":::", as.character(x[[3]])))
        }
        return(unlist(lapply(as.list(x), triple_colon_calls)))
    }
    if (is.pairlist(x) || is.list(x)) {
        return(unlist(lapply(as.list(x), triple_colon_calls)))
    }
    character(0)
}

test_that("all the unexported functions that biocthis uses exist", {
    ns <- asNamespace("biocthis")
    calls <- unique(unlist(lapply(
        ls(ns, all.names = TRUE),
        function(f) triple_colon_calls(get(f, envir = ns))
    )))
    ## Make sure that the search works
    expect_true("usethis:::project_name" %in% calls)

    parts <- strsplit(calls, ":::", fixed = TRUE)
    missing <- calls[!vapply(parts, function(x) {
        exists(x[[2]], envir = asNamespace(x[[1]]), inherits = FALSE)
    }, logical(1))]
    expect_identical(
        missing,
        character(0),
        info = paste(
            "These functions no longer exist:",
            paste(missing, collapse = ", ")
        )
    )
})

test_that("the usethis templates that biocthis uses exist", {
    expect_true(nzchar(
        system.file(
            "templates", "readme-rmd-pre-commit.sh",
            package = "usethis"
        )
    ))
})
