## Create an empty R package in a temporary directory, which R removes at the
## end of the session, and make it the active usethis project until the
## calling test ends. Use git = TRUE to also initialize a git repository.
local_bioc_pkg <- function(
    name = "testpkg",
    git = FALSE,
    env = parent.frame()
) {
    pkg <- file.path(tempfile("biocthis"), name)
    dir.create(dirname(pkg))
    suppressMessages(
        usethis::create_package(pkg, open = FALSE, rstudio = FALSE)
    )
    if (git) {
        testthat::skip_if(!nzchar(Sys.which("git")), "git is not available")
        system2("git", c("init", "-q", pkg))
    }
    usethis::local_project(pkg, quiet = TRUE, .local_envir = env)
    pkg
}

## Lines with template placeholders such as {{Package}} that were not filled
## in. GitHub Actions expressions such as ${{ matrix.config.os }} are fine.
unfilled_placeholders <- function(file) {
    contents <- readLines(file, warn = FALSE)
    grep("(^|[^$])\\{\\{", contents, value = TRUE)
}

## Expect that a file exists, has no unfilled placeholders, and optionally
## that it mentions some text, such as the package name
expect_template_file <- function(file, mentions = NULL) {
    testthat::expect_true(file.exists(file), info = file)
    testthat::expect_identical(unfilled_placeholders(file), character(0))
    if (!is.null(mentions)) {
        testthat::expect_true(
            any(grepl(mentions, readLines(file, warn = FALSE), fixed = TRUE)),
            info = paste(file, "should mention", mentions)
        )
    }
}

desc_field <- function(pkg, field) {
    desc <- read.dcf(file.path(pkg, "DESCRIPTION"))
    if (field %in% colnames(desc)) unname(desc[1, field]) else NA_character_
}

## The dev scripts link to the guide to the dev scripts in their own language
## when there is a translation of it, and to the English guide otherwise. The
## Spanish guide is a vignette, while the other translations are only on the
## documentation website. See vignettes/articles/README.md.
dev_guide_urls <- function(lang) {
    base <- "https://lcolladotor.github.io/biocthis/articles/"
    english <- paste0(base, "biocthis_dev_scripts.html")
    if (lang == "en") {
        return(english)
    }
    if (lang == "es") {
        return(paste0(base, "biocthis_dev_scripts_es.html"))
    }
    c(english, paste0(base, lang, "/biocthis_dev_scripts_", lang, ".html"))
}
