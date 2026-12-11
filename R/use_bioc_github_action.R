## By Marcel Ramos (@LiNk-NY) in
## https://github.com/lcolladotor/biocthis/pull/11
.normalizeVersion <- function() {
    if (BiocManager:::isDevel()) {
        "devel"
    } else {
        paste0("RELEASE_", gsub("\\.", "_", BiocManager::version()))
    }
}

.GHARversion <- function(biocdocker) {
    ## For R CMD check
    BiocStatus <- Bioc <- NULL

    info <- BiocManager:::.version_map_get_online(
        "https://bioconductor.org/config.yaml"
    )
    info <- subset(info, BiocStatus != "future")

    if (biocdocker == "devel") {
        res <- subset(info, BiocStatus == "devel")

        ## Check the latest "release" version. If the R version is older than
        ## the R version for Bioc-devel, this means that we are working with R-devel
        ## and need to use that version for r-lib/actions/setup-r to recognize it
        ## https://github.com/r-lib/actions/tree/master/setup-r
        last_rel <- as.character(subset(info, BiocStatus == "release")[, "R"])
        res[, "R"] <- ifelse(last_rel == res[, "R"], last_rel, "devel")
    } else if (biocdocker == "release") {
        res <- subset(info, BiocStatus == "release")
    } else {
        biocdocker <- gsub("^RELEASE_", "", toupper(biocdocker))
        biocdocker <- gsub("_", ".", biocdocker)
        res <- subset(info, Bioc == biocdocker)
    }

    c("R" = as.character(res[, "R"]), "Bioc" = as.character(res[, "Bioc"]))
}

## Validate the 'os' argument of use_bioc_github_action() and return the
## standardized OS names used in the 'check_os' env variable of the GHA workflow
.check_os <- function(os, call = rlang::caller_env()) {
    valid <- c(
        "linux" = "linux",
        "ubuntu" = "linux",
        "macos" = "macOS",
        "mac" = "macOS",
        "windows" = "windows",
        "win" = "windows"
    )
    valid_os <- c("linux", "macOS", "windows")
    if (!is.character(os) || length(os) == 0 || anyNA(os)) {
        cli::cli_abort(
            c(
                "{.arg os} must be a character vector with one or more of
                {.or {.val {valid_os}}}.",
                "x" = "You supplied {.obj_type_friendly {os}}."
            ),
            call = call
        )
    }
    key <- tolower(trimws(os))
    invalid <- os[!key %in% names(valid)]
    if (length(invalid) > 0) {
        cli::cli_abort(
            c(
                "Invalid {.arg os} value{?s}: {.val {invalid}}.",
                "i" = "Valid options are {.or {.val {valid_os}}}."
            ),
            call = call
        )
    }
    unique(unname(valid[key]))
}

## Validate the 'cancel_outdated' argument of use_bioc_github_action() and
## use_bioc_runiverse_action(), and return the prefix for the 'concurrency'
## lines of the GHA workflow: nothing to use them, or a comment to skip them
.cancel_prefix <- function(cancel_outdated, call = rlang::caller_env()) {
    if (!rlang::is_bool(cancel_outdated)) {
        cli::cli_abort(
            c(
                "{.arg cancel_outdated} must be {.val {TRUE}} or
                {.val {FALSE}}.",
                "x" = "You supplied {.obj_type_friendly {cancel_outdated}}."
            ),
            call = call
        )
    }
    if (cancel_outdated) "" else "# "
}

#' Create a biocthis-style GitHub Actions workflow
#'
#' This function is very similar to `usethis::use_github_action()` except
#' that it uses a template from `biocthis`. It creates a Bioconductor-friendly
#' GitHub action workflow for your package. You can also use this GitHub
#' Actions workflow by executing `usethis::use_github_action()`.
#'
#' For the full history on how this GitHub Actions workflow came to be, check
#' the "biocthis developer notes" vignette
#' <https://lcolladotor.github.io/biocthis/articles/biocthis_dev_notes.html>.
#'
#' @param biocdocker A `character(1)` specifying the Bioconductor docker
#' version you want to use. Valid names are `"release"`, `"devel"` or in the
#' `"RELEASE_X_Y"` format such as `"RELEASE_3_11"`. `"release"` is a special case
#' where the latest bioc-release version will be automatically detected. Check
#' <http://bioconductor.org/help/docker/> for more information on the
#' Bioconductor docker images.
#' @param pkgdown A `logical(1)` specifying whether to run `pkgdown`. Check
#' <https://cran.r-project.org/web/packages/pkgdown/index.html> for more
#' information on `pkgdown` which is useful for creating documentation
#' websites. If `TRUE`, then `pkgdown` will only run on the Linux
#' (Bioconductor docker) test.
#' @param testthat A `logical(1)` specifying whether to run `testthat`. Check
#' <https://cran.r-project.org/web/packages/testthat/index.html> for more
#' information about `testthat` which is useful for unit tests. The
#' testing chapter at <https://r-pkgs.org/tests.html> is also very useful.
#' @param covr A `logical(1)` specifying whether to run `covr`. Check
#' <https://cran.r-project.org/web/packages/covr/index.html> for more
#' information about `covr`, which is useful for displaying for assessing
#' your test coverage. If `TRUE`, then `covr` will only run on the Linux
#' (Bioconductor docker) test.
#' @param covr_coverage_type A `character(1)` specifying the code used to
#' calculate the `covr` coverage. Option are package `"tests"`, `"vignettes"`,
#' `"examples"`, `"all"`, or `"none"`. The default is `"all"`.
#' @param RUnit A `logical(1)` specifying whether to run `RUnit` unit tests.
#' Check <http://bioconductor.org/developers/how-to/unitTesting-guidelines/>
#' for more information about `RUnit`.
#' @param pkgdown_covr_branch A `character(1)` specifying the name of the GitHub
#' branch that will be used creating the `pkgdown` website and running `covr`.
#' Since biocthis version 1.9.3 this changed from "master" to "devel" by default
#' to match <https://twitter.com/Bioconductor/status/1631234299423850497>.
#' @param docker A `logical(1)` specifying whether to build a docker image
#' with the resulting package. This will also create a `Dockerfile` based on
#' the `bioconductor/bioconductor_docker` image that matches `biocdocker`.
#' To push the image to Docker Hub, the workflow needs the `DOCKERHUB_USERNAME`
#' and `DOCKERHUB_TOKEN` secrets in your GitHub repository. You can
#' alternatively try using this excellent template:
#' <https://github.com/seandavi/BuildABiocWorkshop>.
#' @param os A `character()` vector specifying the operating systems where
#' `R CMD check` will run. Valid options are `"linux"`, `"macOS"`, and
#' `"windows"` (case insensitive). By default all three are used, which matches
#' the platforms supported by Bioconductor. This sets the `check_os`
#' environment variable at the top of the GitHub Actions workflow, which you
#' can also edit directly later on, for example to only test on Linux most
#' of the time and on all three operating systems once in a while. Note that
#' `pkgdown` and `covr` only run on Linux.
#' @param docker_shiny A `logical(1)` specifying whether the `Dockerfile`
#' created with `docker = TRUE` should be for a shiny app. If `TRUE`, the
#' `Dockerfile` is based on the `bioconductor/shiny` image and uses Shiny
#' Server to show the shiny app from your package on port 3838. By default,
#' it assumes that your app is in the `inst/shiny` directory of your package:
#' check the comments in the resulting `Dockerfile` if it is not.
#' @param cancel_outdated A `logical(1)` specifying whether to cancel the runs
#' of the workflow that are still in progress for the same branch or pull
#' request when you push new commits, since their results would be outdated.
#' This saves time and GitHub Actions minutes, which matters most when you push
#' several commits in a row. If `FALSE`, the `concurrency` lines of the
#' workflow that do this are commented out, so every run finishes.
#'
#' @return This function adds and/or replaces the
#' `.github/workflows/check-bioc.yml` file in your R package.
#'
#' @seealso [use_bioc_runiverse_action()] for a workflow that runs the same
#' checks as R-universe does for Bioconductor packages.
#' @export
#'
#' @import usethis
#' @importFrom utils browseURL
#'
#' @examples
#' \dontrun{
#' ## Run this function in your package
#' biocthis::use_bioc_github_action()
#' }
#'
#' ## I have the following options on my ~/.Rprofile set
#' ## Check
#' ## <https://github.com/lcolladotor/biocthis/issues/9#issuecomment-702401032>
#' ## for more information.
#' options("biocthis.pkgdown" = TRUE)
#' options("biocthis.testthat" = TRUE)
#'
#' ## You can also control which operating systems to test on by default
#' # options("biocthis.os" = c("linux", "macOS"))
#'
#' ## or keep the runs that become outdated when you push new commits
#' # options("biocthis.cancel_outdated" = FALSE)
#'
#' ## To build a docker image that runs the shiny app from your package
#' # biocthis::use_bioc_github_action(docker = TRUE, docker_shiny = TRUE)
use_bioc_github_action <- function(
    biocdocker = "release",
    pkgdown = getOption("biocthis.pkgdown", FALSE),
    testthat = getOption("biocthis.testthat", FALSE),
    covr = testthat,
    covr_coverage_type = getOption("biocthis.covr_coverage_type", "all"),
    RUnit = getOption("biocthis.RUnit", FALSE),
    pkgdown_covr_branch = getOption("biocthis.pkgdown_covr_branch", "devel"),
    docker = getOption("biocthis.docker", FALSE),
    os = getOption("biocthis.os", c("linux", "macOS", "windows")),
    docker_shiny = getOption("biocthis.docker_shiny", FALSE),
    cancel_outdated = getOption("biocthis.cancel_outdated", TRUE)
) {
    if (!missing(biocdocker)) {
        if (!grepl("^devel$|^RELEASE_|^release$", biocdocker[[1]])) {
            cli::cli_abort(c(
                "{.arg biocdocker} must be {.val release}, {.val devel}, or
                in the {.val RELEASE_X_Y} format, such as {.val RELEASE_3_22}.",
                "x" = "You supplied {.val {biocdocker}}."
            ))
        }
    }

    opts_coverage_type <- c("tests", "vignettes", "examples", "all", "none")
    if (!covr_coverage_type %in% opts_coverage_type) {
        cli::cli_abort(c(
            "{.arg covr_coverage_type} must be one of
            {.or {.val {opts_coverage_type}}}.",
            "x" = "You supplied {.val {covr_coverage_type}}."
        ))
    }

    os <- .check_os(os)
    cancel_prefix <- .cancel_prefix(cancel_outdated)
    if (!rlang::is_bool(docker_shiny)) {
        cli::cli_abort(c(
            "{.arg docker_shiny} must be {.val {TRUE}} or {.val {FALSE}}.",
            "x" = "You supplied {.obj_type_friendly {docker_shiny}}."
        ))
    }
    ## Ignore the biocthis.docker_shiny option when not building a docker image
    if (docker_shiny && !isTRUE(docker) && !missing(docker_shiny)) {
        cli::cli_abort(c(
            "{.arg docker_shiny} only works with {.code docker = TRUE}.",
            "i" = "Use {.code use_bioc_github_action(docker = TRUE,
            docker_shiny = TRUE)} to build a docker image for your shiny
            app."
        ))
    }
    if (!"linux" %in% os && (pkgdown || covr)) {
        cli::cli_warn(c(
            "{.arg pkgdown} and {.arg covr} only run on Linux.",
            "i" = "They will not run since {.arg os} does not include
            {.val linux}."
        ))
    }

    ## Set the variables to be used in the template GHA workflow
    repo_spec <- get_github_spec()
    datalist <- list(
        bioc_version = ifelse(
            biocdocker == "devel",
            "bioc-devel",
            ifelse(
                biocdocker == "release",
                "bioc-release",
                .GHARversion(biocdocker)[["Bioc"]]
            )
        ),
        ## The Bioconductor docker images use 'latest' for the current
        ## Bioconductor release, and have no 'release' tag
        dockerversion = ifelse(biocdocker == "release", "latest", biocdocker),
        Package = usethis:::project_name(),
        has_testthat = ifelse(testthat, "true", "false"),
        run_covr = ifelse(covr, "true", "false"),
        covr_coverage_type = covr_coverage_type,
        run_pkgdown = ifelse(pkgdown, "true", "false"),
        has_RUnit = ifelse(RUnit, "true", "false"),
        pkgdown_covr_branch = pkgdown_covr_branch,
        pkgdown_install = ifelse(
            biocdocker == "devel",
            'remotes::install_github("r-lib/pkgdown")',
            'remotes::install_cran("pkgdown")'
        ),
        run_docker = ifelse(docker, "true", "false"),
        check_os = paste(os, collapse = ", "),
        cancel_prefix = cancel_prefix,
        biocthis_version = as.character(utils::packageVersion("biocthis"))
    )

    ## Ask users to update the permissions for runners on GitHub
    if (!is.null(repo_spec)) {
        if (pkgdown) {
            settings_url <- paste0(
                "https://github.com/",
                tolower(repo_spec),
                "/settings/actions"
            )
            .ui_bullets(c(
                "!" = "For the automatic {.pkg pkgdown} updates to work, go to
                {.url {settings_url}} and enable
                {.strong Workflow permissions > Read and write permissions}.
                Then click save."
            ))
        }
        if (pkgdown && interactive()) {
            utils::browseURL(paste0(
                "https://github.com/",
                tolower(repo_spec),
                "/settings/actions"
            ))
        }
    }

    ## Create Dockerfile if needed as well
    if (docker) {
        new_docker <-
            use_template(
                ifelse(docker_shiny, "Dockerfile-shiny", "Dockerfile"),
                "Dockerfile",
                data = datalist,
                open = TRUE,
                package = "biocthis",
                ignore = usethis:::is_package()
            )
    }

    ## Locate the template GHA workflow
    template <- system.file(
        package = "biocthis",
        "templates",
        "check-bioc.yml",
        mustWork = TRUE
    )
    contents <- readLines(template)

    ## The code below is similar in results to whisker::whisker.render(). It
    ## skips the GitHub Actions expressions such as ${{ github.ref }}.
    idx <- grep("(^|[^$])\\{\\{", contents)
    parts <- contents[idx]
    pco <- vector("character", length(parts))
    for (i in seq_along(parts)) {
        pco[[i]] <- mapply(
            function(x, y) {
                parts[[i]] <<- gsub(x, y, parts[[i]], fixed = TRUE)
            },
            x = paste0("{{", names(datalist), "}}"),
            y = datalist
        )[[length(datalist)]]
    }
    contents[idx] <- pco

    ## code taken from usethis
    usethis:::use_dot_github(ignore = TRUE)
    save_as <- fs::path(".github", "workflows", "check-bioc.yml")
    usethis:::create_directory(dirname(usethis::proj_path(save_as)))
    new <- usethis::write_over(usethis::proj_path(save_as), contents)
    invisible(new)
}
