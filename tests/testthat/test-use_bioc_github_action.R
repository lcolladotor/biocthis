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
    pkg <- local_bioc_pkg()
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
    expect_identical(unfilled_placeholders(gha), character(0))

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

test_that("use_bioc_github_action(docker = TRUE) creates a Dockerfile", {
    pkg <- local_bioc_pkg()
    suppressMessages(use_bioc_github_action(docker = TRUE))
    expect_template_file(file.path(pkg, "Dockerfile"))
    expect_true(
        "  run_docker: 'true'" %in%
            readLines(file.path(pkg, ".github", "workflows", "check-bioc.yml"))
    )
    ## The Bioconductor docker images have no 'release' tag
    expect_identical(
        readLines(file.path(pkg, "Dockerfile"))[[1]],
        "FROM bioconductor/bioconductor_docker:latest"
    )

    unlink(file.path(pkg, "Dockerfile"))
    suppressMessages(
        use_bioc_github_action(biocdocker = "devel", docker = TRUE)
    )
    expect_identical(
        readLines(file.path(pkg, "Dockerfile"))[[1]],
        "FROM bioconductor/bioconductor_docker:devel"
    )
})

test_that("use_bioc_github_action(docker_shiny = TRUE) is for shiny apps", {
    pkg <- local_bioc_pkg("shinypkg")
    suppressMessages(
        use_bioc_github_action(docker = TRUE, docker_shiny = TRUE)
    )
    dockerfile <- file.path(pkg, "Dockerfile")
    expect_template_file(dockerfile, "shinypkg")
    contents <- readLines(dockerfile)
    expect_identical(contents[[1]], "FROM bioconductor/shiny:latest")
    expect_true(any(grepl(
        'system.file("shiny", package = "shinypkg")',
        contents,
        fixed = TRUE
    )))
    ## The shiny image has no rstudio user
    expect_false(any(grepl("rstudio", contents)))

    expect_error(
        use_bioc_github_action(docker_shiny = TRUE),
        "docker = TRUE",
        class = "rlang_error"
    )
    expect_error(
        use_bioc_github_action(docker = TRUE, docker_shiny = "yes"),
        class = "rlang_error"
    )

    ## The biocthis.docker_shiny option only matters with docker = TRUE
    unlink(dockerfile)
    rlang::local_options(biocthis.docker_shiny = TRUE)
    expect_no_error(suppressMessages(use_bioc_github_action()))
    expect_false(file.exists(dockerfile))
})

test_that("use_bioc_github_action(pkgdown = TRUE) explains the permissions", {
    local_bioc_pkg()
    local_mocked_bindings(get_github_spec = function() "Someone/GHpkg")
    ## local_bioc_pkg() silences the usethis messages
    rlang::local_options(usethis.quiet = FALSE)
    expect_message(
        use_bioc_github_action(pkgdown = TRUE),
        "https://github.com/someone/ghpkg/settings/actions",
        fixed = TRUE
    )
})

test_that("use_bioc_github_action() can cancel outdated runs", {
    pkg <- local_bioc_pkg()
    gha <- file.path(pkg, ".github", "workflows", "check-bioc.yml")
    concurrency <- c(
        "concurrency:",
        "  group: ${{ github.workflow }}-${{ github.ref }}",
        "  cancel-in-progress: true"
    )

    suppressMessages(use_bioc_github_action())
    contents <- readLines(gha)
    expect_true(all(concurrency %in% contents))
    expect_identical(unfilled_placeholders(gha), character(0))

    ## With cancel_outdated = FALSE, the same lines are commented out
    unlink(gha)
    rlang::local_options(biocthis.cancel_outdated = FALSE)
    suppressMessages(use_bioc_github_action())
    contents <- readLines(gha)
    expect_false(any(concurrency %in% contents))
    expect_true(all(paste("#", concurrency) %in% contents))

    expect_error(
        use_bioc_github_action(cancel_outdated = NA),
        "must be TRUE or FALSE",
        class = "rlang_error"
    )
})

test_that("use_bioc_github_action() limits permissions and caches by version", {
    pkg <- local_bioc_pkg()
    gha <- file.path(pkg, ".github", "workflows", "check-bioc.yml")
    suppressMessages(use_bioc_github_action())
    workflow <- suppressWarnings(yaml::read_yaml(gha))

    ## Read-only by default, with write access only to deploy pkgdown
    expect_identical(workflow$permissions, list(contents = "read"))
    jobs <- workflow$jobs
    expect_identical(
        jobs[["build-check"]]$permissions,
        list(contents = "write")
    )
    expect_null(jobs[["docker-build-and-push"]]$permissions)

    ## The cache key uses the cache-version environment variable, which
    ## users can change to start from an empty cache
    steps <- jobs[["build-check"]]$steps
    names(steps) <- vapply(steps, `[[`, character(1), "name")
    cache <- steps[["Restore R package cache"]]$with
    expect_match(cache$key, "${{ env.cache-version }}", fixed = TRUE)
    expect_match(cache$key, "${{ runner.arch }}", fixed = TRUE)
    expect_true(startsWith(cache$key, cache[["restore-keys"]]))
    expect_false(grepl("inputs.cache-version", cache$key, fixed = TRUE))

    expect_identical(
        steps[["Test coverage"]]$env$CODECOV_TOKEN,
        "${{ secrets.CODECOV_TOKEN }}"
    )

    ## R expects the string "yes", which yaml::read_yaml() would read as TRUE
    expect_true("      R_KEEP_PKG_SOURCE: yes" %in% readLines(gha))
})
