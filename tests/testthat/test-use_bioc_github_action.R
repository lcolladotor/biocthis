test_that(".check_os() validates and standardizes OS names", {
    expect_identical(
        .check_os(c("linux", "macOS", "windows")),
        c("linux", "macOS", "windows")
    )
    expect_identical(.check_os(c(" Ubuntu ", "MAC", "win")), c(
        "linux", "macOS", "windows"
    ))
    expect_identical(.check_os(c("linux", "Linux", "ubuntu")), "linux")
    expect_error(
        .check_os("solaris"),
        "Invalid `os` value",
        class = "rlang_error"
    )
    expect_error(.check_os(character(0)), "one or more")
    expect_error(.check_os(NA_character_), "one or more")
    expect_error(.check_os(1), "one or more")
})

test_that("use_bioc_github_action() sets check_os from the 'os' argument", {
    pkg <- file.path(tempfile("biocthisos"), "testpkg")
    dir.create(dirname(pkg))
    suppressMessages(
        usethis::create_package(pkg, open = FALSE, rstudio = FALSE)
    )
    on.exit(unlink(dirname(pkg), recursive = TRUE), add = TRUE)
    usethis::local_project(pkg, quiet = TRUE)
    gha <- file.path(pkg, ".github", "workflows", "check-bioc.yml")

    suppressMessages(use_bioc_github_action())
    expect_true("  check_os: 'linux, macOS, windows'" %in% readLines(gha))
    expect_true("  workflow_dispatch:" %in% readLines(gha))
    version_line <- paste0(
        "## This file was created with biocthis version ",
        utils::packageVersion("biocthis"),
        ". If you have a newer"
    )
    expect_true(version_line %in% readLines(gha))

    ## usethis::write_over() does not overwrite files in non-interactive
    ## sessions, so remove the workflow before creating it again
    unlink(gha)
    suppressMessages(use_bioc_github_action(os = c("Linux", "mac")))
    contents <- readLines(gha)
    expect_true("  check_os: 'linux, macOS'" %in% contents)
    ## All template placeholders should be filled in
    expect_false(any(grepl("[^$]\\{\\{", contents)))

    unlink(gha)
    expect_warning(
        suppressMessages(use_bioc_github_action(os = "macOS", pkgdown = TRUE)),
        "only run on Linux"
    )
    expect_true("  check_os: 'macOS'" %in% readLines(gha))
})

test_that("use_bioc_github_action() checks its arguments", {
    expect_error(
        use_bioc_github_action(biocdocker = "3.22"),
        "RELEASE_X_Y",
        class = "rlang_error"
    )
    expect_error(
        use_bioc_github_action(covr_coverage_type = "some"),
        "must be one of",
        class = "rlang_error"
    )
    ## The error mentions the exported function, not the internal helper
    err <- tryCatch(
        use_bioc_github_action(os = "solaris"),
        error = function(e) e
    )
    expect_identical(as.character(err$call[[1]]), "use_bioc_github_action")
})
