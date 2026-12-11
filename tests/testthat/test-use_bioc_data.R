lazydata <- function(pkg) desc_field(pkg, "LazyData")

test_that("use_bioc_data_raw() creates a script at inst/scripts", {
    pkg <- local_bioc_pkg()
    suppressMessages(use_bioc_data_raw("my_data", open = FALSE))
    script <- file.path(pkg, "inst", "scripts", "my_data.R")
    expect_true(file.exists(script))
    contents <- readLines(script)
    expect_true(
        "biocthis::use_bioc_data(my_data, overwrite = TRUE)" %in% contents
    )
    expect_false(any(grepl("\\{\\{", contents)))
    ## Unlike data-raw/, inst/scripts/ should be included in the package
    expect_false(file.exists(file.path(pkg, ".Rbuildignore")) &&
        any(grepl("scripts", readLines(file.path(pkg, ".Rbuildignore")))))

    expect_error(use_bioc_data_raw("1bad"), "valid R object name")
    expect_error(use_bioc_data_raw(c("a", "b")), "valid R object name")
})

test_that("use_bioc_data() saves data without LazyData: true", {
    pkg <- local_bioc_pkg()
    expect_true(is.na(lazydata(pkg)))

    my_data <- data.frame(x = 1:3)
    suppressMessages(use_bioc_data(my_data))
    rda <- file.path(pkg, "data", "my_data.rda")
    expect_true(file.exists(rda))
    expect_identical(lazydata(pkg), "false")
    expect_identical(as.character(tools::checkRdaFiles(rda)$compress), "xz")

    loaded <- new.env()
    load(rda, envir = loaded)
    expect_identical(loaded$my_data, my_data)

    ## overwrite is passed to usethis::use_data()
    expect_error(suppressMessages(use_bioc_data(my_data)), "overwrite")
    expect_no_error(suppressMessages(use_bioc_data(my_data, overwrite = TRUE)))
})

test_that("use_bioc_data() finds objects in the calling function", {
    pkg <- local_bioc_pkg()
    save_inner <- function() {
        inner_data <- letters
        suppressMessages(use_bioc_data(inner_data))
    }
    save_inner()
    expect_true(file.exists(file.path(pkg, "data", "inner_data.rda")))
})

test_that("use_bioc_data() does not change an existing LazyData field", {
    pkg <- local_bioc_pkg()
    desc_file <- file.path(pkg, "DESCRIPTION")
    writeLines(c(readLines(desc_file), "LazyData: true"), desc_file)
    my_data <- 1:3
    ## local_project(quiet = TRUE) silences the usethis messages
    rlang::local_options(usethis.quiet = FALSE)
    expect_message(use_bioc_data(my_data), "discourages")
    expect_identical(lazydata(pkg), "true")
})

test_that("use_bioc_data(internal = TRUE) saves R/sysdata.rda", {
    pkg <- local_bioc_pkg()
    a <- 1
    b <- 2
    suppressMessages(use_bioc_data(a, b, internal = TRUE))
    expect_true(file.exists(file.path(pkg, "R", "sysdata.rda")))
    expect_false(dir.exists(file.path(pkg, "data")))
    expect_true(is.na(lazydata(pkg)))
})

test_that(".bioc_data_doc() includes @usage data()", {
    doc <- .bioc_data_doc(c("a", "b"), "mypkg")
    expect_true(all(c("#' @usage data(\"a\")", "#' @usage data(\"b\")") %in%
        doc))
    expect_true("#' data(\"a\", package = \"mypkg\")" %in% doc)
    expect_true(all(c("\"a\"", "\"b\"") %in% doc))
})

test_that("messages respect options(usethis.quiet = TRUE)", {
    rlang::local_options(usethis.quiet = TRUE)
    expect_silent(.ui_bullets(c("i" = "hidden")))
    expect_silent(.ui_code_block("hidden <- TRUE", copy = FALSE))
    rlang::local_options(usethis.quiet = FALSE)
    expect_message(.ui_bullets(c("i" = "shown")), "shown")
})
