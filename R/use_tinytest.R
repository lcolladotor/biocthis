uses_tinytest <- function() {
    paths <- proj_path(
        c(file.path("inst", "tinytest"), path("tests", "tinytest.R"))
    )
    any(file.exists(paths))
}

use_tinytest_impl <- function() {
    ## R CMD check needs tinytest in Suggests since tests/tinytest.R uses it.
    ## Unlike usethis::use_package(), this works without tinytest installed.
    desc::desc_set_dep(
        "tinytest",
        type = "Suggests",
        file = proj_path("DESCRIPTION")
    )
    .ui_bullets(c(
        "v" = "Adding {.pkg tinytest} to {.field Suggests} field in
        DESCRIPTION."
    ))
    if (!rlang::is_installed("tinytest")) {
        .ui_bullets(c(
            "i" = "Install {.pkg tinytest} to run your tests with
            {.run install.packages(\"tinytest\")}."
        ))
    }
    use_directory(file.path("inst", "tinytest"))
    use_directory("tests")
    use_template("tinytest.R",
        save_as = file.path("tests", "tinytest.R"),
        data = list(name = usethis:::project_name()), package = "biocthis"
    )
}

#' Use the `tinytest` framework for unit tests
#'
#' This function works similarly to `usethis::use_testthat()`. It sets up the
#' minimal files required to make `tinytest` compatible with the current
#' project.
#'
#' `tinytest` (<https://cran.r-project.org/package=tinytest>) is a lightweight
#' unit testing framework without dependencies, which you can use instead of
#' `testthat`. See <https://contributions.bioconductor.org/tests.html> for
#' the Bioconductor guidelines on unit tests.
#'
#' `use_tinytest()` adds `tinytest` to the `Suggests` field of your
#' `DESCRIPTION` file, creates the `inst/tinytest` directory where your test
#' files will be, and creates a `tests/tinytest.R` file. `R CMD check` runs
#' `tests/tinytest.R`, which runs all your tests with
#' `tinytest::test_package()`. To run them yourself, install your package and
#' run `tinytest::test_package("yourpackage")`, or use
#' `tinytest::run_test_dir("inst/tinytest")` from the root of your package.
#'
#' `use_tiny_test()` creates a test file called `test_<name>.R` in the
#' `inst/tinytest` directory, and runs `use_tinytest()` first if needed. If
#' you don't specify `name` and you are using RStudio or Positron, it uses
#' the name of the R file you have open, so you can create the tests for
#' `R/foo.R` at `inst/tinytest/test_foo.R`. Each test file is a regular R
#' script that uses functions like `tinytest::expect_equal()`.
#'
#' @return
#'   * use_tinytest: creates a `tinytest.R` file in the `tests` directory
#'   * use_tiny_test: creates a `test_<name>.R` file in the `inst/tinytest`
#'   directory where are to reside
#'
#' @export
use_tinytest <- function() {
    use_tinytest_impl()
}

#' @describeIn use_tinytest add a unit test file for testing functions in the
#'   current R file
#'
#' @inheritParams usethis::use_test
#'
#' @export
use_tiny_test <- function(name = NULL, open = interactive()) {
    if (!uses_tinytest()) {
        use_tinytest_impl()
    }
    if (is.null(name)) {
        name <- .active_r_file_name()
    }
    ## Avoid creating test_name.R.R files
    name <- sub("\\.[Rr]$", "", name)
    path <- file.path("inst", "tinytest", paste0("test_", name, ".R"))
    edit_file(proj_path(path), open = open)
}

## Find the name (without the .R extension) of the R file that is open in
## RStudio or Positron, which can be a file at R/ or a test at inst/tinytest/
.active_r_file_name <- function(call = rlang::caller_env()) {
    if (!rlang::is_installed("rstudioapi") || !rstudioapi::isAvailable()) {
        cli::cli_abort(
            c(
                "{.arg name} is missing.",
                "i" = "Specify {.arg name}, or open the R file you want to
                test in RStudio or Positron."
            ),
            call = call
        )
    }
    path <- rstudioapi::getSourceEditorContext()$path
    if (is.null(path) || !nzchar(path)) {
        cli::cli_abort(
            c(
                "No saved file is open in RStudio or Positron.",
                "i" = "Specify {.arg name}, or open the R file you want to
                test."
            ),
            call = call
        )
    }
    rel <- fs::path_rel(
        fs::path_real(path),
        fs::path_real(usethis::proj_get())
    )
    dir <- as.character(fs::path_dir(rel))
    if (!dir %in% c("R", file.path("inst", "tinytest"))) {
        cli::cli_abort(
            c(
                "The open file must be at {.path R/} or
                {.path inst/tinytest/}.",
                "x" = "The open file is {.path {rel}}."
            ),
            call = call
        )
    }
    name <- sub("\\.[Rr]$", "", fs::path_file(rel))
    if (dir != "R") {
        name <- sub("^test[-_]", "", name)
    }
    name
}
