## Create an empty package in a temporary directory, which R removes at the
## end of the session, and make it the active project for the calling test
local_tiny_pkg <- function(env = parent.frame()) {
    pkg <- file.path(tempfile("biocthistiny"), "tinypkg")
    dir.create(dirname(pkg))
    suppressMessages(
        usethis::create_package(pkg, open = FALSE, rstudio = FALSE)
    )
    usethis::local_project(pkg, quiet = TRUE, .local_envir = env)
    pkg
}

test_that("use_tiny_test() creates test files at inst/tinytest", {
    pkg <- local_tiny_pkg()
    suppressMessages(use_tiny_test("foo", open = FALSE))
    expect_true(file.exists(file.path(pkg, "tests", "tinytest.R")))
    expect_true(file.exists(file.path(pkg, "inst", "tinytest", "test_foo.R")))

    ## Names with the .R extension do not create test_bar.R.R files
    suppressMessages(use_tiny_test("bar.R", open = FALSE))
    expect_true(file.exists(file.path(pkg, "inst", "tinytest", "test_bar.R")))
    expect_false(
        file.exists(file.path(pkg, "inst", "tinytest", "test_bar.R.R"))
    )
})

test_that("use_tiny_test() needs a name outside of RStudio or Positron", {
    local_tiny_pkg()
    local_mocked_bindings(isAvailable = function(...) FALSE,
        .package = "rstudioapi")
    err <- tryCatch(use_tiny_test(open = FALSE), error = function(e) e)
    expect_s3_class(err, "rlang_error")
    expect_match(conditionMessage(err), "is missing")
    expect_identical(as.character(err$call[[1]]), "use_tiny_test")
})

test_that("use_tiny_test() uses the file open in RStudio or Positron", {
    pkg <- local_tiny_pkg()
    open_file <- NULL
    local_mocked_bindings(
        isAvailable = function(...) TRUE,
        getSourceEditorContext = function(...) list(path = open_file),
        .package = "rstudioapi"
    )

    dir.create(file.path(pkg, "inst", "tinytest"), recursive = TRUE)
    writeLines("myfun <- function() 1", file.path(pkg, "R", "myfun.R"))
    open_file <- file.path(pkg, "R", "myfun.R")
    suppressMessages(use_tiny_test(open = FALSE))
    expect_true(
        file.exists(file.path(pkg, "inst", "tinytest", "test_myfun.R"))
    )

    ## An open tinytest file maps back to itself
    open_file <- file.path(pkg, "inst", "tinytest", "test_myfun.R")
    expect_identical(.active_r_file_name(), "myfun")

    ## Files elsewhere are not valid
    writeLines("", file.path(pkg, "other.R"))
    open_file <- file.path(pkg, "other.R")
    expect_error(.active_r_file_name(), "must be at", class = "rlang_error")

    ## Unsaved files have an empty path
    open_file <- ""
    expect_error(.active_r_file_name(), "No saved file", class = "rlang_error")
})
