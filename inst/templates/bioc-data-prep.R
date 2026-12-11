## Code to prepare the `{{name}}` dataset
##
## Bioconductor requires that you document how the data in your package was
## created, including where it came from (such as URLs, versions, and dates
## when you downloaded it). This script is saved at inst/scripts/ so that it is
## included in your package, as recommended at
## https://contributions.bioconductor.org/data.html.
##
## If this script reads raw data files that you also want to include in your
## package, save them at inst/extdata/. When you run this script from the
## root of your package, you can read them with paths such as:
##   file.path("inst", "extdata", "your_file.txt")
## In the code of your package, such as in examples and vignettes, use instead:
##   system.file("extdata", "your_file.txt", package = "{{package}}")
##
## Large datasets should go to ExperimentHub instead. See
## https://contributions.bioconductor.org/data.html for more details.

## Code to prepare `{{name}}` goes here

## Save `{{name}}` at data/{{name}}.rda
biocthis::use_bioc_data({{name}}, overwrite = TRUE)

## Then document `{{name}}` at R/data.R using the template that
## biocthis::use_bioc_data() prints.

## Reproducibility information
options(width = 120)
sessioninfo::session_info()
