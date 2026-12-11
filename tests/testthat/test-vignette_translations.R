## Checks the translations of the vignettes. The Spanish ones are vignettes at
## vignettes/<name>_es.Rmd, and the ones in other languages are only on the
## documentation website, at vignettes/articles/<lang>/<name>_<lang>.Rmd. See
## vignettes/articles/README.md for how to add a translation.

## The vignettes that are translated. The developer notes are only in English.
translated_vignettes <- c(
    "biocthis", "biocthis_dev_scripts", "biocthis_workshop"
)

## The vignette sources are only available when testing from the source
## directory, and vignettes/articles is not part of the package tarball.
vignettes_dir <- function() {
    test_path("..", "..", "vignettes")
}

## Read a vignette as UTF-8 text
read_vignette <- function(file) {
    readLines(file, encoding = "UTF-8", warn = FALSE)
}

## The code chunks of a vignette: their headers, such as ```{r "name"}, and
## their code
vignette_chunks <- function(lines) {
    starts <- grep("^```\\{", lines)
    ends <- grep("^```\\s*$", lines)
    lapply(starts, function(start) {
        end <- ends[ends > start][1]
        code <- character()
        if (end > start + 1) {
            code <- lines[(start + 1):(end - 1)]
        }
        list(header = lines[start], code = code)
    })
}

## The code of a chunk without its comments, so that translations can change
## the comments but not the code
chunk_code <- function(chunk) {
    if (!grepl("^```\\{r", chunk$header) || length(chunk$code) == 0) {
        return(chunk$code)
    }
    pd <- utils::getParseData(parse(text = chunk$code, keep.source = TRUE))
    pd <- pd[pd$terminal & pd$token != "COMMENT", ]
    pd[order(pd$line1, pd$col1), "text"]
}

## The explicit header anchors, such as {#create-pkg}, which other vignettes
## and the dev scripts link to
vignette_anchors <- function(lines) {
    regmatches(lines, regexpr("\\{#[^}]+\\}", lines))
}

## The fenced divs, such as the ::: {.poll} questions of the workshop
vignette_divs <- function(lines) {
    sort(grep("^:::+ *\\{", lines, value = TRUE))
}

vignette_index_entry <- function(lines) {
    sub(".*\\\\VignetteIndexEntry\\{(.*)\\}.*", "\\1", grep(
        "\\VignetteIndexEntry{",
        lines,
        fixed = TRUE,
        value = TRUE
    ))
}

## All the translations: the English vignette, the language, the source file,
## and the path of the page on the documentation website
vignette_translations <- function() {
    vig <- vignettes_dir()
    spanish <- file.path(vig, paste0(translated_vignettes, "_es.Rmd"))
    spanish <- spanish[file.exists(spanish)]
    articles <- list.files(
        file.path(vig, "articles"),
        pattern = "\\.Rmd$",
        recursive = TRUE,
        full.names = TRUE
    )
    files <- c(spanish, articles)
    lang <- c(
        rep("es", length(spanish)),
        basename(dirname(articles))
    )
    name <- sub("\\.Rmd$", "", basename(files))
    english <- substr(name, 1, nchar(name) - nchar(lang) - 1)
    url <- ifelse(
        lang == "es",
        paste0(name, ".html"),
        paste0(lang, "/", name, ".html")
    )
    data.frame(
        file = files,
        lang = lang,
        name = name,
        english = english,
        url = url,
        stringsAsFactors = FALSE
    )
}

test_that("every vignette except the developer notes has a Spanish version", {
    skip_if_not(
        dir.exists(vignettes_dir()),
        "The vignette sources are not available"
    )
    expect_true(all(file.exists(
        file.path(vignettes_dir(), paste0(translated_vignettes, "_es.Rmd"))
    )))
})

test_that("the translated vignettes follow the naming conventions", {
    skip_if_not(
        dir.exists(vignettes_dir()),
        "The vignette sources are not available"
    )
    translations <- vignette_translations()
    langs <- setdiff(names(.dev_langs), "en")
    for (i in seq_len(nrow(translations))) {
        tr <- translations[i, ]
        ## A language with dev scripts. Spanish is not in vignettes/articles.
        expect_true(tr$lang %in% langs, info = tr$file)
        expect_false(
            tr$lang == "es" && grepl("articles", tr$file, fixed = TRUE),
            info = tr$file
        )
        ## Named after the English vignette and the language
        expect_true(endsWith(tr$name, paste0("_", tr$lang)), info = tr$file)
        expect_true(tr$english %in% translated_vignettes, info = tr$file)
    }
})

test_that("the translated vignettes have the same code as the English ones", {
    skip_if_not(
        dir.exists(vignettes_dir()),
        "The vignette sources are not available"
    )
    translations <- vignette_translations()
    for (i in seq_len(nrow(translations))) {
        tr <- translations[i, ]
        info <- paste(tr$file, "differs from", tr$english)
        english <- read_vignette(
            file.path(vignettes_dir(), paste0(tr$english, ".Rmd"))
        )
        translation <- read_vignette(tr$file)

        ## Same chunks, with the same options and the same code. Only the
        ## comments can change.
        en_chunks <- vignette_chunks(english)
        tr_chunks <- vignette_chunks(translation)
        expect_identical(
            vapply(tr_chunks, `[[`, character(1), "header"),
            vapply(en_chunks, `[[`, character(1), "header"),
            info = info
        )
        if (length(tr_chunks) == length(en_chunks)) {
            for (j in seq_along(en_chunks)) {
                expect_identical(
                    chunk_code(tr_chunks[[j]]),
                    chunk_code(en_chunks[[j]]),
                    info = paste(info, "in chunk", en_chunks[[j]]$header)
                )
            }
        }

        ## The same link targets and the same polls, exercises, and notes
        expect_setequal(
            vignette_anchors(translation),
            vignette_anchors(english)
        )
        expect_identical(
            vignette_divs(translation),
            vignette_divs(english),
            info = info
        )

        ## A translated title, and a link to the English version
        expect_length(vignette_index_entry(translation), 1)
        expect_false(
            identical(
                vignette_index_entry(translation),
                vignette_index_entry(english)
            ),
            info = paste(tr$file, "has the English title")
        )
        expect_true(
            any(grepl(
                paste0("biocthis/articles/", tr$english, ".html"),
                translation,
                fixed = TRUE
            )),
            info = paste(tr$file, "does not link to the English version")
        )
    }
})

test_that("the translated vignettes are linked and listed on the website", {
    skip_if_not(
        dir.exists(vignettes_dir()),
        "The vignette sources are not available"
    )
    translations <- vignette_translations()
    pkgdown <- readLines(
        test_path("..", "..", "_pkgdown.yml"),
        encoding = "UTF-8"
    )
    for (i in seq_len(nrow(translations))) {
        tr <- translations[i, ]
        ## The English vignette links to its translation
        english <- read_vignette(
            file.path(vignettes_dir(), paste0(tr$english, ".Rmd"))
        )
        expect_true(
            any(grepl(
                paste0("biocthis/articles/", tr$url),
                english,
                fixed = TRUE
            )),
            info = paste(tr$english, "does not link to", tr$url)
        )
        ## The language has an uncommented section in _pkgdown.yml
        section <- if (tr$lang == "es") {
            'ends_with("_es")'
        } else {
            paste0('starts_with("articles/', tr$lang, '/")')
        }
        expect_true(
            any(trimws(pkgdown) == paste("-", section)),
            info = paste("_pkgdown.yml does not list", tr$lang)
        )
        ## The dev scripts in that language link to their translated guide
        if (tr$english == "biocthis_dev_scripts") {
            script <- readLines(
                system.file(
                    "templates", tr$lang, "01_create_pkg.R",
                    package = "biocthis"
                ),
                encoding = "UTF-8"
            )
            expect_true(
                any(grepl(
                    paste0("biocthis/articles/", tr$url, "#create-pkg"),
                    script,
                    fixed = TRUE
                )),
                info = paste(
                    "The", tr$lang, "dev scripts do not link to", tr$url
                )
            )
        }
    }
})
