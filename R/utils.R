get_github_spec <- function() {
    tryCatch(usethis:::target_repo_spec(ask = FALSE), error = function(e) NULL)
}

## Show messages to users with cli. Like usethis, these messages are not shown
## when options(usethis.quiet = TRUE).
##
## The names of 'x' are the bullet types from cli::cli_bullets(), such as
## "v" (done), "i" (information), "!" (warning), "x" (problem), and "*" (to do).
.ui_bullets <- function(x, .envir = parent.frame()) {
    if (isTRUE(getOption("usethis.quiet", default = FALSE))) {
        return(invisible())
    }
    cli::cli_bullets(x, .envir = .envir)
}

## Show code to users with cli and copy it to their clipboard in interactive
## sessions. Like usethis, this code is not shown when
## options(usethis.quiet = TRUE).
.ui_code_block <- function(x, copy = rlang::is_interactive()) {
    if (isTRUE(getOption("usethis.quiet", default = FALSE))) {
        return(invisible())
    }
    cli::cli_code(x)
    if (copy && requireNamespace("clipr", quietly = TRUE) &&
        clipr::clipr_available()) {
        clipr::write_clip(x)
        .ui_bullets(c("i" = "Copied to your clipboard."))
    }
    invisible()
}
