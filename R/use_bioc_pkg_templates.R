#' Create a biocthis package template R scripts
#'
#' This function creates the `dev` directory and in it, it creates R script
#' files that you can follow to create your own Bioconductor-friendly R
#' package. These R scripts include all the commands you need to get started =)
#' The commands are designed to be run on the order given, though we also
#' encourage you to check the latest utility functions in the `usethis`
#' package. The `dev` directory will not be version controlled as requested by
#' Bioconductor package reviewers, such as
#' [Mireia Ramos-Rodríguez (`@mireia-bioinfo`)](https://github.com/mireia-bioinfo), at
#' <https://github.com/Bioconductor/Contributions/issues/3503> and
#' recommendations from
#' <https://contributions.bioconductor.org/general.html?q=unnec#undesirable-files>.
#'
#' The "Guide to the biocthis dev scripts" vignette explains each step of
#' these scripts in detail, along with caveats and things to be aware of. Each
#' script links to its section of the guide at
#' <https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html>.
#'
#' For more details on how this function came to be, check:
#' <https://github.com/r-lib/actions/issues/84>
#' <https://github.com/r-lib/styler/issues/636>
#' <https://github.com/Bioconductor/BiocCheck/issues/57>
#' <https://github.com/Bioconductor/bioconductor.org/issues/54>
#' <https://github.com/r-lib/usethis/issues/1108>
#' as well as the "biocthis developer notes" vignette
#' <https://lcolladotor.github.io/biocthis/articles/biocthis_dev_notes.html>.
#'
#' The comments in the scripts are available in several languages, which you
#' can choose with the `lang` argument. The R code is the same in every
#' language, and the links point to the guide vignette, which is in English.
#' These languages include those of the translations of the Bioconductor
#' Code of Conduct at <https://www.bioconductor.org/about/code-of-conduct/>
#' and those of the R translation teams at
#' <https://developer.r-project.org/TranslationTeams.html>.
#'
#' @inheritParams use_bioc_readme_rmd
#' @param lang A `character(1)` with the language for the comments in the
#' scripts: `"en"` (English, the default), `"ca"` (Catalan), `"da"` (Danish),
#' `"de"` (German), `"es"` (Spanish), `"fa"` (Persian), `"fi"` (Finnish),
#' `"fr"` (French), `"it"` (Italian), `"ja"` (Japanese), `"ko"` (Korean),
#' `"lt"` (Lithuanian), `"nl"` (Dutch), `"nn"` (Norwegian Nynorsk), `"pl"`
#' (Polish), `"pt_BR"` (Brazilian Portuguese), `"ru"` (Russian), `"tr"`
#' (Turkish), `"zh_CN"` (Simplified Chinese), or `"zh_TW"` (Traditional
#' Chinese). These are the codes R uses for its own translations. The case
#' doesn't matter, and `"pt-BR"` works too. Git terms such as
#' commit, branch, push, and pull request are kept in English in every
#' language, as they appear in RStudio and on GitHub. You can set the default
#' with `options(biocthis.lang = "es")` in your `.Rprofile` file, which you
#' can open with `usethis::edit_r_profile()`.
#'
#' @return This function adds and/or replaces the `dev` files in your
#' R package. That is:
#' * `dev/01_create_pkg.R`
#' * `dev/02_git_github_setup.R`
#' * `dev/03_core_files.R`
#' * `dev/04_update.R`
#' @export
#' @import usethis
#' @importFrom fs path
#'
#' @examples
#' \dontrun{
#' ## Run this function in your package
#' use_bioc_pkg_templates()
#' }
#'
#' ## Create an example package for illustrative purposes.
#' ## Note: you do not need to run this for your own package!
#' pkgdir <- biocthis_example_pkg()
#'
#' ## Create the biocthis templates
#' biocthis::use_bioc_pkg_templates()
#'
#' ## Create them with comments in Spanish in another example package
#' pkgdir_es <- biocthis_example_pkg("biocthisexamplees")
#' biocthis::use_bioc_pkg_templates(lang = "es")
use_bioc_pkg_templates <- function(
    open = rlang::is_interactive(),
    lang = getOption("biocthis.lang", "en")
) {
    lang <- .check_lang(lang)
    repo_spec <- get_github_spec()
    data <- list(
        Package = usethis:::project_name(),
        github_spec_lowercase = if (!is.null(repo_spec)) tolower(repo_spec) else
            "",
        ## Used by 01_create_pkg.R to re-create the scripts in the same language
        lang_arg = if (lang == "en") "" else paste0('lang = "', lang, '"')
    )
    use_directory("dev")
    use_build_ignore(fs::path("dev"))
    use_git_ignore("dev")
    for (script in .dev_scripts) {
        use_template(
            ## The English scripts are at inst/templates and the translations
            ## at inst/templates/<lang>
            if (lang == "en") script else file.path(lang, script),
            fs::path("dev", script),
            data = data,
            package = "biocthis",
            open = open
        )
    }
    invisible(TRUE)
}

.dev_scripts <- c(
    "01_create_pkg.R",
    "02_git_github_setup.R",
    "03_core_files.R",
    "04_update.R"
)

## Languages available for the dev scripts
## The codes match the ones R uses for its own translations, listed at
## https://developer.r-project.org/TranslationTeams.html
.dev_langs <- c(
    "en" = "English",
    "ca" = "Catalan",
    "da" = "Danish",
    "de" = "German",
    "es" = "Spanish",
    "fa" = "Persian",
    "fi" = "Finnish",
    "fr" = "French",
    "it" = "Italian",
    "ja" = "Japanese",
    "ko" = "Korean",
    "lt" = "Lithuanian",
    "nl" = "Dutch",
    "nn" = "Norwegian Nynorsk",
    "pl" = "Polish",
    "pt_BR" = "Brazilian Portuguese",
    "ru" = "Russian",
    "tr" = "Turkish",
    "zh_CN" = "Simplified Chinese",
    "zh_TW" = "Traditional Chinese"
)

## Match the language code ignoring case, and accept "-" instead of "_", such
## as "pt-br" for "pt_BR"
.check_lang <- function(lang, call = rlang::caller_env()) {
    key <- function(x) tolower(gsub("-", "_", x, fixed = TRUE))
    idx <- if (rlang::is_string(lang)) match(key(lang), key(names(.dev_langs)))
    if (length(idx) == 0 || is.na(idx)) {
        cli::cli_abort(
            c(
                "{.arg lang} must be one of {.or {.val {names(.dev_langs)}}}.",
                "x" = "You supplied {.val {lang}}.",
                "i" = "Check {.help biocthis::use_bioc_pkg_templates} for the
                language of each code."
            ),
            call = call
        )
    }
    names(.dev_langs)[[idx]]
}
