## Tests for the functions that create files from the biocthis templates, many
## of which are the Bioconductor-friendly versions of usethis functions. See
## https://github.com/lcolladotor/biocthis/issues/48

test_that("use_bioc_citation() creates inst/CITATION", {
    pkg <- local_bioc_pkg("citepkg")
    suppressMessages(use_bioc_citation())
    expect_template_file(file.path(pkg, "inst", "CITATION"), "citepkg")
    ## The CITATION file must be valid R code
    expect_no_error(parse(file.path(pkg, "inst", "CITATION")))
})

test_that("the CITATION file from use_bioc_citation() works", {
    pkg <- local_bioc_pkg("citepkg")
    local_mocked_bindings(get_github_spec = function() "someone/citepkg")
    ## Use a title with characters that need escaping
    title <- "Analyze \"Spatial\" Data & More"
    desc <- read.dcf(file.path(pkg, "DESCRIPTION"))
    desc[1, "Title"] <- title
    write.dcf(desc, file.path(pkg, "DESCRIPTION"))
    suppressMessages(use_bioc_citation())

    meta <- as.list(read.dcf(file.path(pkg, "DESCRIPTION"))[1, ])
    cit <- expect_no_warning(
        utils::readCitationFile(file.path(pkg, "inst", "CITATION"), meta)
    )
    expect_length(cit, 2)
    expect_identical(cit[[1]]$title, title)
    expect_identical(cit[[1]]$doi, "10.18129/B9.bioc.citepkg")
    expect_match(
        cit[[1]]$note,
        "^https://github.com/someone/citepkg - R package version"
    )
})

test_that("use_bioc_coc() creates the code of conduct", {
    pkg <- local_bioc_pkg()
    suppressMessages(use_bioc_coc())
    expect_template_file(file.path(pkg, ".github", "CODE_OF_CONDUCT.md"))
    expect_true(
        "^\\.github$" %in% readLines(file.path(pkg, ".Rbuildignore"))
    )

    ## It can also be saved elsewhere
    suppressMessages(use_bioc_coc(path = "docs"))
    expect_template_file(file.path(pkg, "docs", "CODE_OF_CONDUCT.md"))
})

test_that("use_bioc_feature_request_template() and use_bioc_issue_template()", {
    pkg <- local_bioc_pkg("issuepkg")
    templates <- file.path(pkg, ".github", "ISSUE_TEMPLATE")
    suppressMessages(use_bioc_feature_request_template())
    expect_template_file(
        file.path(templates, "feature_request_template.md"),
        "issuepkg"
    )
    suppressMessages(use_bioc_issue_template())
    expect_template_file(file.path(templates, "issue_template.md"), "issuepkg")
})

test_that("use_bioc_news_md() creates NEWS.md", {
    pkg <- local_bioc_pkg("newspkg")
    suppressMessages(use_bioc_news_md(open = FALSE))
    expect_template_file(file.path(pkg, "NEWS.md"), "newspkg")
})

test_that("use_bioc_pkgdown_css() creates pkgdown/extra.css", {
    pkg <- local_bioc_pkg()
    suppressMessages(use_bioc_pkgdown_css())
    expect_template_file(file.path(pkg, "pkgdown", "extra.css"))
    expect_true("^pkgdown$" %in% readLines(file.path(pkg, ".Rbuildignore")))
})

test_that("use_bioc_support() creates .github/SUPPORT.md", {
    pkg <- local_bioc_pkg("supportpkg")
    suppressMessages(use_bioc_support())
    expect_template_file(file.path(pkg, ".github", "SUPPORT.md"), "supportpkg")
})

test_that("use_bioc_pkg_templates() creates the dev scripts", {
    pkg <- local_bioc_pkg("devpkg")
    suppressMessages(use_bioc_pkg_templates(open = FALSE))
    for (f in c(
        "01_create_pkg.R", "02_git_github_setup.R", "03_core_files.R",
        "04_update.R"
    )) {
        expect_template_file(file.path(pkg, "dev", f))
        ## The dev scripts must be valid R code
        expect_no_error(parse(file.path(pkg, "dev", f)))
    }
    expect_true("^dev$" %in% readLines(file.path(pkg, ".Rbuildignore")))
    expect_true("dev" %in% readLines(file.path(pkg, ".gitignore")))
})

test_that("use_bioc_readme_rmd() creates README.Rmd", {
    pkg <- local_bioc_pkg("readmepkg")
    expect_true(suppressMessages(use_bioc_readme_rmd(open = FALSE)))
    expect_template_file(file.path(pkg, "README.Rmd"), "readmepkg")
    expect_true(
        "^README\\.Rmd$" %in% readLines(file.path(pkg, ".Rbuildignore"))
    )
    ## The README.Rmd has a place for the badges
    expect_true("<!-- badges: start -->" %in%
        readLines(file.path(pkg, "README.Rmd")))

    ## It does not overwrite an existing README.Rmd
    expect_false(suppressMessages(use_bioc_readme_rmd(open = FALSE)))
})

test_that("use_bioc_readme_rmd() adds a pre-commit hook with git", {
    pkg <- local_bioc_pkg(git = TRUE)
    suppressMessages(use_bioc_readme_rmd(open = FALSE))
    expect_true(file.exists(file.path(pkg, ".git", "hooks", "pre-commit")))
})

test_that("use_bioc_badges() adds the Bioconductor badges to the README", {
    pkg <- local_bioc_pkg("badgepkg")
    suppressMessages(use_bioc_readme_rmd(open = FALSE))
    suppressMessages(use_bioc_badges())
    readme <- readLines(file.path(pkg, "README.Rmd"))
    badges <- readme[
        seq(
            which(readme == "<!-- badges: start -->"),
            which(readme == "<!-- badges: end -->")
        )
    ]
    for (badge in c(
        "Bioc release status", "Bioc devel status", "R-universe checks",
        "Bioc downloads rank", "Bioc support", "Bioc history",
        "Bioc last commit", "Bioc dependencies"
    )) {
        expect_true(
            any(grepl(paste0("[![", badge, "]"), badges, fixed = TRUE)),
            info = badge
        )
    }
    expect_true(all(grepl("badgepkg", badges[grepl("^\\[!\\[", badges)])))

    expect_error(use_bioc_build_badge("other"))

    ## The R-universe badges are from the Bioconductor universe
    expect_true(paste0(
        "[![R-universe checks]",
        "(https://bioc.r-universe.dev/badgepkg/badges/checks)]",
        "(https://bioc.r-universe.dev/badgepkg)"
    ) %in% badges)
    suppressMessages(use_bioc_runiverse_badge("version"))
    expect_true(paste0(
        "[![R-universe version]",
        "(https://bioc.r-universe.dev/badgepkg/badges/version)]",
        "(https://bioc.r-universe.dev/badgepkg)"
    ) %in% readLines(file.path(pkg, "README.Rmd")))
    expect_error(use_bioc_runiverse_badge("other"))
})

test_that("use_bioc_description() creates a Bioconductor DESCRIPTION", {
    pkg <- local_bioc_pkg("descpkg")
    ## usethis does not overwrite files in non-interactive sessions
    unlink(file.path(pkg, "DESCRIPTION"))
    suppressMessages(use_bioc_description())
    expect_identical(desc_field(pkg, "Package"), "descpkg")
    expect_identical(desc_field(pkg, "Version"), "0.99.0")
    expect_identical(desc_field(pkg, "biocViews"), "Software")
    expect_identical(desc_field(pkg, "License"), "Artistic-2.0")
    expect_identical(desc_field(pkg, "Date"), as.character(Sys.Date()))
    ## Without a GitHub repository, there are no URL and BugReports fields
    expect_true(is.na(desc_field(pkg, "URL")))
    expect_true(is.na(desc_field(pkg, "BugReports")))

    unlink(file.path(pkg, "DESCRIPTION"))
    suppressMessages(
        use_bioc_description(biocViews = "ExperimentHub", report_bioc = TRUE)
    )
    expect_identical(desc_field(pkg, "biocViews"), "ExperimentHub")
    expect_match(desc_field(pkg, "Imports"), "ExperimentHubData")
    expect_identical(
        desc_field(pkg, "BugReports"),
        "https://support.bioconductor.org/tag/descpkg"
    )

    expect_error(use_bioc_description(biocViews = c("Software", "Other")))
})

test_that("use_bioc_description() links to the GitHub repository", {
    pkg <- local_bioc_pkg("ghpkg")
    local_mocked_bindings(get_github_spec = function() "someone/ghpkg")
    unlink(file.path(pkg, "DESCRIPTION"))
    suppressMessages(use_bioc_description())
    expect_identical(desc_field(pkg, "URL"), "https://github.com/someone/ghpkg")
    expect_identical(
        desc_field(pkg, "BugReports"),
        "https://github.com/someone/ghpkg/issues/"
    )
})

test_that("use_bioc_vignette() creates a vignette and its dependencies", {
    pkg <- local_bioc_pkg("vigpkg")
    suppressMessages(use_bioc_vignette("vigpkg", "Introduction to vigpkg"))
    vignette <- file.path(pkg, "vignettes", "vigpkg.Rmd")
    expect_template_file(vignette, "Introduction to vigpkg")
    suggests <- trimws(strsplit(desc_field(pkg, "Suggests"), ",")[[1]])
    expect_true(all(c(
        "BiocStyle", "knitr", "RefManageR", "rmarkdown", "sessioninfo",
        "testthat"
    ) %in% suggests))
    expect_identical(desc_field(pkg, "VignetteBuilder"), "knitr")

    expect_error(use_bioc_vignette("not a valid name"))
})

test_that("use_tinytest() sets up tinytest", {
    pkg <- local_bioc_pkg("tinypkg")
    suppressMessages(use_tinytest())
    expect_template_file(file.path(pkg, "tests", "tinytest.R"), "tinypkg")
    expect_true(dir.exists(file.path(pkg, "inst", "tinytest")))
    ## R CMD check needs tinytest to be declared since tests/tinytest.R uses it
    expect_match(desc_field(pkg, "Suggests"), "tinytest")
})

test_that("biocthis_example_pkg() creates and activates an example package", {
    ## Restore the active project at the end of this test
    local_bioc_pkg()
    name <- basename(tempfile("biocthisexample"))
    pkgdir <- suppressMessages(biocthis_example_pkg(name))
    expect_identical(pkgdir, file.path(tempdir(), name))
    expect_true(file.exists(file.path(pkgdir, "DESCRIPTION")))
    expect_identical(
        normalizePath(usethis::proj_get()),
        normalizePath(pkgdir)
    )

    ## Calling it again with the same name starts from a new package
    writeLines("old", file.path(pkgdir, "R", "old.R"))
    pkgdir <- suppressMessages(biocthis_example_pkg(name))
    expect_true(file.exists(file.path(pkgdir, "DESCRIPTION")))
    expect_false(file.exists(file.path(pkgdir, "R", "old.R")))
    unlink(pkgdir, recursive = TRUE)
})

test_that("the dev scripts link to their section of the guide vignette", {
    ## The vignette source is in vignettes/ when testing from the source
    ## directory, and in doc/ when the package is installed with its vignettes.
    ## Find it before local_bioc_pkg() changes the working directory.
    rmd <- c(
        test_path("..", "..", "vignettes", "biocthis_dev_scripts.Rmd"),
        system.file("doc", "biocthis_dev_scripts.Rmd", package = "biocthis")
    )
    rmd <- normalizePath(rmd[nzchar(rmd) & file.exists(rmd)])

    pkg <- local_bioc_pkg()
    suppressMessages(use_bioc_pkg_templates(open = FALSE))
    scripts <- c(
        "01_create_pkg.R" = "create-pkg",
        "02_git_github_setup.R" = "git-github-setup",
        "03_core_files.R" = "core-files",
        "04_update.R" = "update"
    )
    guide <- paste0(
        "https://lcolladotor.github.io/biocthis/articles/",
        "biocthis_dev_scripts.html"
    )
    for (f in names(scripts)) {
        expect_true(
            paste0("## ", guide, "#", scripts[[f]]) %in%
                readLines(file.path(pkg, "dev", f)),
            info = f
        )
    }

    skip_if(length(rmd) == 0, "The guide vignette source is not available")
    vignette <- readLines(rmd[[1]])
    for (anchor in scripts) {
        expect_true(
            any(grepl(paste0("{#", anchor, "}"), vignette, fixed = TRUE)),
            info = anchor
        )
    }
})

test_that("the functions used in the dev scripts exist", {
    pkg <- local_bioc_pkg()
    suppressMessages(use_bioc_pkg_templates(open = FALSE))
    calls <- unique(unlist(lapply(
        list.files(file.path(pkg, "dev"), full.names = TRUE),
        function(f) {
            pd <- utils::getParseData(parse(f, keep.source = TRUE))
            pd <- pd[pd$terminal, ]
            idx <- which(pd$token == "NS_GET")
            paste0(pd$text[idx - 1], "::", pd$text[idx + 1])
        }
    )))
    ## Make sure that the search works
    expect_true("usethis::use_git" %in% calls)

    parts <- strsplit(calls, "::", fixed = TRUE)
    installed <- vapply(parts, function(x) {
        requireNamespace(x[[1]], quietly = TRUE)
    }, logical(1))
    missing <- calls[installed][!vapply(parts[installed], function(x) {
        exists(x[[2]], envir = asNamespace(x[[1]]), inherits = FALSE)
    }, logical(1))]
    expect_identical(
        missing,
        character(0),
        info = paste(
            "The dev scripts use functions that no longer exist:",
            paste(missing, collapse = ", ")
        )
    )
})

test_that("the translated dev scripts have the same code as the English ones", {
    ## Only the comments should differ between languages, so that the
    ## translations don't fall behind when the English scripts change
    code_tokens <- function(file) {
        pd <- utils::getParseData(
            parse(file, keep.source = TRUE, encoding = "UTF-8")
        )
        pd[pd$terminal & pd$token != "COMMENT", "text"]
    }
    templates <- system.file("templates", package = "biocthis")
    scripts <- c(
        "01_create_pkg.R", "02_git_github_setup.R", "03_core_files.R",
        "04_update.R"
    )
    ## Every language has its own directory, and there are no extra ones
    langs <- setdiff(names(.dev_langs), "en")
    expect_setequal(
        list.dirs(templates, full.names = FALSE, recursive = FALSE),
        langs
    )
    for (lang in langs) {
        for (script in scripts) {
            expect_identical(
                code_tokens(file.path(templates, lang, script)),
                code_tokens(file.path(templates, script)),
                info = paste(
                    "inst/templates", lang, script,
                    "has different code than the English version"
                )
            )
        }
    }
})

test_that("use_bioc_pkg_templates() creates the dev scripts in each language", {
    for (lang in names(.dev_langs)) {
        ## Package names can't have underscores, as in "pt_BR"
        pkg <- local_bioc_pkg(paste0("langpkg", gsub("_", "", lang)))
        suppressMessages(use_bioc_pkg_templates(open = FALSE, lang = lang))
        script <- readLines(
            file.path(pkg, "dev", "01_create_pkg.R"),
            encoding = "UTF-8"
        )
        expect_template_file(
            file.path(pkg, "dev", "01_create_pkg.R"),
            paste0("langpkg", gsub("_", "", lang))
        )
        ## The scripts link to the guide in their language, if there is one
        expect_true(
            any(paste0("## ", dev_guide_urls(lang), "#create-pkg") %in% script),
            info = lang
        )
        ## 01_create_pkg.R re-creates the scripts in the same language
        expected_call <- if (lang == "en") {
            "biocthis::use_bioc_pkg_templates()"
        } else {
            paste0('biocthis::use_bioc_pkg_templates(lang = "', lang, '")')
        }
        expect_true(expected_call %in% script, info = lang)
    }

    ## The biocthis.lang option sets the default language
    pkg <- local_bioc_pkg("langpkgopt")
    rlang::local_options(biocthis.lang = "es")
    suppressMessages(use_bioc_pkg_templates(open = FALSE))
    expect_true(any(grepl(
        "Crea el paquete de R",
        readLines(file.path(pkg, "dev", "01_create_pkg.R"), encoding = "UTF-8"),
        fixed = TRUE
    )))

    err <- tryCatch(
        use_bioc_pkg_templates(open = FALSE, lang = "xx"),
        error = function(e) e
    )
    expect_s3_class(err, "rlang_error")
    expect_match(conditionMessage(err), "must be one of")
    expect_identical(as.character(err$call[[1]]), "use_bioc_pkg_templates")

    ## Language codes ignore case and accept "-" instead of "_"
    expect_identical(.check_lang("ES"), "es")
    expect_identical(.check_lang("pt-br"), "pt_BR")
    expect_error(.check_lang(c("es", "fr")), class = "rlang_error")
    expect_error(.check_lang(NA_character_), class = "rlang_error")
})
