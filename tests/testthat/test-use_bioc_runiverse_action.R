## Based on the tests by @xec-cm from
## https://github.com/lcolladotor/biocthis/pull/63
test_that("use_bioc_runiverse_action() creates the R-universe workflow", {
    pkg <- local_bioc_pkg()
    workflows <- file.path(pkg, ".github", "workflows")
    runiverse <- file.path(workflows, "r-universe.yml")

    ## It explains how to add a badge for the results of this workflow.
    ## local_bioc_pkg() hides the usethis messages, so show them again.
    rlang::local_options(usethis.quiet = FALSE)
    messages <- character()
    withCallingHandlers(
        use_bioc_runiverse_action(),
        message = function(m) {
            messages <<- c(messages, conditionMessage(m))
            invokeRestart("muffleMessage")
        }
    )
    expect_true(any(grepl(
        'usethis::use_github_actions_badge("r-universe.yml")',
        messages,
        fixed = TRUE
    )))
    contents <- readLines(runiverse)
    expect_true(all(c(
        "  push:",
        "  pull_request:",
        "  workflow_dispatch:",
        "concurrency:",
        "  group: ${{ github.workflow }}-${{ github.ref }}",
        "  cancel-in-progress: true",
        "      skip: 'wasm'",
        "    uses: r-universe-org/workflows/.github/workflows/build.yml@v3",
        "      universe: bioc",
        "      organization: bioconductor # for BiocCheck checks"
    ) %in% contents))
    expect_true(paste0(
        "## This file was created with biocthis version ",
        utils::packageVersion("biocthis"),
        " using"
    ) %in% contents)
    expect_identical(unfilled_placeholders(runiverse), character(0))
    expect_true("^\\.github$" %in% readLines(file.path(pkg, ".Rbuildignore")))

    ## It only creates the R-universe workflow
    expect_identical(list.files(workflows), "r-universe.yml")
    expect_false(file.exists(file.path(pkg, "Dockerfile")))
})

test_that("use_bioc_runiverse_action() and use_bioc_github_action() coexist", {
    pkg <- local_bioc_pkg()
    workflows <- file.path(pkg, ".github", "workflows")
    check_bioc <- file.path(workflows, "check-bioc.yml")

    suppressMessages(use_bioc_github_action())
    check_bioc_contents <- readLines(check_bioc)
    suppressMessages(use_bioc_runiverse_action())
    expect_identical(readLines(check_bioc), check_bioc_contents)
    expect_setequal(
        list.files(workflows),
        c("check-bioc.yml", "r-universe.yml")
    )
})

test_that("use_bioc_runiverse_action() sets the platforms to skip", {
    pkg <- local_bioc_pkg()
    runiverse <- file.path(pkg, ".github", "workflows", "r-universe.yml")
    skip_line <- function() {
        grep("^      skip: ", readLines(runiverse), value = TRUE)
    }

    ## usethis::write_over() does not overwrite files in non-interactive
    ## sessions, so remove the workflow before creating it again
    suppressMessages(
        use_bioc_runiverse_action(skip = c("MacOS", " windows", "macos"))
    )
    expect_identical(skip_line(), "      skip: 'macos, windows'")

    unlink(runiverse)
    suppressMessages(use_bioc_runiverse_action(skip = character(0)))
    expect_identical(skip_line(), "      skip: ''")

    unlink(runiverse)
    suppressMessages(use_bioc_runiverse_action(skip = NULL))
    expect_identical(skip_line(), "      skip: ''")

    ## The default can be set with an option
    unlink(runiverse)
    rlang::local_options(biocthis.runiverse_skip = c("wasm", "windows"))
    suppressMessages(use_bioc_runiverse_action())
    expect_identical(skip_line(), "      skip: 'wasm, windows'")

    expect_error(
        use_bioc_runiverse_action(skip = "mac"),
        "Invalid `skip` value",
        class = "rlang_error"
    )
    expect_error(
        use_bioc_runiverse_action(skip = 1),
        "must be a character vector",
        class = "rlang_error"
    )
})

test_that("use_bioc_runiverse_action() can keep the outdated runs", {
    pkg <- local_bioc_pkg()
    runiverse <- file.path(pkg, ".github", "workflows", "r-universe.yml")

    suppressMessages(use_bioc_runiverse_action(cancel_outdated = FALSE))
    contents <- readLines(runiverse)
    expect_false("concurrency:" %in% contents)
    expect_true(all(c(
        "# concurrency:",
        "#   group: ${{ github.workflow }}-${{ github.ref }}",
        "#   cancel-in-progress: true"
    ) %in% contents))
    expect_identical(unfilled_placeholders(runiverse), character(0))

    expect_error(
        use_bioc_runiverse_action(cancel_outdated = "no"),
        "must be TRUE or FALSE",
        class = "rlang_error"
    )
})
