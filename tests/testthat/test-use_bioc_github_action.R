test_that(".check_os() validates and standardizes OS names", {
    expect_identical(
        .check_os(c("linux", "macOS", "windows")),
        c("linux", "macOS", "windows")
    )
    expect_identical(.check_os(c(" Ubuntu ", "MAC", "win")), c(
        "linux", "macOS", "windows"
    ))
    expect_identical(.check_os(c("linux", "Linux", "ubuntu")), "linux")
    expect_error(.check_os("solaris"), "Invalid 'os' value")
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
    expect_false(file.exists(file.path(dirname(gha), "r-universe.yml")))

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

test_that("use_bioc_github_action() can generate the R-universe workflow", {
    pkg <- file.path(tempfile("biocthisruniverse"), "testpkg")
    dir.create(dirname(pkg))
    on.exit(unlink(dirname(pkg), recursive = TRUE), add = TRUE)
    suppressMessages(
        usethis::create_package(pkg, open = FALSE, rstudio = FALSE)
    )
    usethis::local_project(pkg, quiet = TRUE)
    workflows <- file.path(pkg, ".github", "workflows")
    legacy <- file.path(workflows, "check-bioc.yml")
    runiverse <- file.path(workflows, "r-universe.yml")

    expect_error(
        use_bioc_github_action(workflow = "r-universe", pkgdown = TRUE),
        "does not use these arguments: pkgdown"
    )
    expect_false(file.exists(runiverse))

    old_options <- options(biocthis.pkgdown = TRUE, biocthis.docker = TRUE)
    on.exit(options(old_options), add = TRUE)
    suppressMessages(use_bioc_github_action(workflow = "r-universe"))
    expect_true(all(c(
        "  push:",
        "  pull_request:",
        "    uses: r-universe-org/workflows/.github/workflows/build.yml@v3",
        "      universe: bioc",
        "      organization: bioconductor"
    ) %in% readLines(runiverse)))
    expect_false(file.exists(legacy))
    expect_false(file.exists(file.path(pkg, "Dockerfile")))

    options(biocthis.pkgdown = FALSE, biocthis.docker = FALSE)
    suppressMessages(use_bioc_github_action())
    legacy_contents <- readLines(legacy)
    suppressMessages(use_bioc_github_action(workflow = "r-universe"))
    expect_identical(readLines(legacy), legacy_contents)
})
