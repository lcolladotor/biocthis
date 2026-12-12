# Translations of the biocthis vignettes

The `biocthis`, `biocthis_dev_scripts`, and `biocthis_workshop` vignettes can be
translated into the same languages as the `dev` scripts from
`use_bioc_pkg_templates()`. The language codes are the ones R uses, as listed by
`biocthis:::.dev_langs`: `ca`, `da`, `de`, `es`, `fa`, `fi`, `fr`, `it`, `ja`,
`ko`, `lt`, `nl`, `nn`, `pl`, `pt_BR`, `ru`, `tr`, `zh_CN`, and `zh_TW`. The
`biocthis_dev_notes` vignette is only in English.

* **Spanish** translations are package vignettes, at `vignettes/<name>_es.Rmd`,
  so they are installed with the package.
* **Other languages** are only on the documentation website. They are in this
  directory, at `vignettes/articles/<lang>/<name>_<lang>.Rmd`, such as
  `vignettes/articles/fr/biocthis_fr.Rmd`. This directory is in `.Rbuildignore`,
  so `R CMD build` leaves them out of the package and Bioconductor doesn't build
  them. `pkgdown` builds them at
  `https://lcolladotor.github.io/biocthis/articles/<lang>/<name>_<lang>.html`.

`tests/testthat/test-vignette_translations.R` checks most of the steps below.
It only runs from the source directory, such as with `devtools::test()`.

## Adding a language

For a language with the code `<lang>`, such as `fr`:

1. Copy each of the three English vignettes to
   `vignettes/articles/<lang>/<name>_<lang>.Rmd`, starting from the Spanish
   translations if that is easier for you.
2. Translate them, following the rules below.
3. Add a link to each translation in the "also available in" line at the top of
   the English vignette and of every translation of it, written in the
   language itself, such as
   `[Français](https://lcolladotor.github.io/biocthis/articles/fr/biocthis_fr.html)`.
   These lines list English first (except in the English vignette), then the
   other languages in the order of their codes.
4. Make sure that `_pkgdown.yml` has a section for the language, so that the
   translations show up in the *Articles* menu of the website. Every language
   of the `dev` scripts already has one.
5. Point the `dev` scripts of the language, at `inst/templates/<lang>/`, to the
   translated guide: change
   `https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html`
   to `https://lcolladotor.github.io/biocthis/articles/<lang>/biocthis_dev_scripts_<lang>.html`,
   and the links to `biocthis.html` to `<lang>/biocthis_<lang>.html`. Remove the
   note that says that the guide is in English.
6. Run `devtools::test()`, and build the website with `pkgdown::build_site()`
   to check that the translations render and that their links work.
7. Add an entry to `NEWS.md`, and thank the people who translated or reviewed
   the vignettes.

## Translation rules

* **Keep the code the same.** Every code chunk must have the same header, such
  as ```` ```{r "gc_v3"} ````, and the same code as the English vignette. Only
  translate the comments inside the chunks. The strings in the code, such as
  error messages, stay in English, so the output is the same as in English.
* **Keep the explicit anchors**, such as `{#create-pkg}`, so that the links from
  other vignettes and from the `dev` scripts keep working. Headers that are only
  code, such as `` ## `use_bioc_github_action()` ``, stay the same.
* **Keep the structure of the workshop**: the same `::: {.poll}`,
  `::: {.challenge}`, and `::: {.instructor}` blocks, with the same emoji.
* **Translate the title** and the `\VignetteIndexEntry`, which must be different
  from the English one.
* **Link to the English version** at the top, and ask readers to report
  translation errors on GitHub, as the Spanish translations do.
* **Link to the translated versions** of the other vignettes, such as
  `<lang>/biocthis_dev_scripts_<lang>.html#create-pkg`, and keep the links to
  pages that only exist in English, such as `biocthis_dev_notes.html`. Mention
  when a link goes to a page in English.
* **Follow the `dev` scripts of the language** for the terminology. Keep Git
  terms such as commit, branch, push, and pull request in English, as they
  appear in RStudio and on GitHub, and keep the names of functions, files, and
  arguments as they are.
* **Ask a native speaker to review the translation**, ideally someone who
  develops R packages.
