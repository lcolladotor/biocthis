## Based on the tests by @xec-cm from
## https://github.com/lcolladotor/biocthis/pull/63
test_that("use_bioc_runiverse_action() creates the R-universe workflow", {
    pkg <- local_bioc_pkg()
    workflows <- file.path(pkg, ".github", "workflows")
    runiverse <- file.path(workflows, "r-universe.yml")

    suppressMessages(use_bioc_runiverse_action())
    contents <- readLines(runiverse)
    expect_true(all(c(
        "  push:",
        "  pull_request:",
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
