## *****************
## Создание пакета R
## *****************

## Подробное объяснение каждого шага этого скрипта (на английском) см. по ссылке
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Для начала установите R с https://cran.r-project.org/
## и RStudio Desktop с https://posit.co/download/rstudio-desktop/
## Обе программы можно установить бесплатно.

## Затем откройте RStudio, так как код, который вы будете запускать, лучше
## выполнять внутри RStudio, поскольку он интерактивный.

## Далее вам, возможно, понадобится установить несколько пакетов R. Это можно
## сделать с помощью следующего кода, который устанавливает только те пакеты,
## которых у вас ещё нет:
if (!requireNamespace("BiocManager", quietly = TRUE)) {
    install.packages("BiocManager")
}
dev_pkgs <- c(
    "available",
    "BiocCheck",
    "BiocStyle",
    "biocthis",
    "devtools",
    "knitr",
    "pkgdown",
    "RefManageR",
    "rmarkdown",
    "rstudioapi",
    "sessioninfo",
    "styler",
    "usethis"
)
dev_pkgs <- dev_pkgs[!dev_pkgs %in% rownames(installed.packages())]
if (length(dev_pkgs) > 0) {
    BiocManager::install(dev_pkgs)
}
## BiocManager устанавливает пакеты как из CRAN, так и из Bioconductor. Чтобы
## проверить, актуальны ли уже установленные у вас пакеты, используйте:
BiocManager::valid()
## Если вам нужна версия biocthis в разработке с GitHub
# BiocManager::install("lcolladotor/biocthis")

## Вот очень краткое описание того, зачем нужны эти пакеты:
## * available: чтобы проверить название вашего пакета
## * BiocCheck: чтобы проверить, что ваш пакет соответствует правилам Bioconductor
## * BiocManager: чтобы устанавливать пакеты Bioconductor
## * BiocStyle: для оформления вашей виньетки и ссылок на другие пакеты
## * devtools: для разработки пакетов R
## * knitr: для создания вашей виньетки
## * pkgdown: для создания красивых сайтов с документацией
## * RefManageR: для цитирования других пакетов в виньетке вашего пакета
## * rmarkdown: для создания README.md и обработки вашей виньетки
## * rstudioapi: для перехода между файлами в RStudio
## * sessioninfo: для подробной информации о сессии R, полезной вам и вашим
##   пользователям
## * usethis: для создания шаблонов, которые помогут быстро начать работу
##   над вашим пакетом R


## У названий пакетов есть определённые правила. Вы также можете использовать:
available::available("{{Package}}")
## чтобы проверить, что название вашего пакета ещё не занято и что у него нет
## значения, о котором вы можете не знать.

usethis::create_package("{{Package}}")
## Это откроет новое окно RStudio

## Примечание: если вы часто создаёте пакеты, посмотрите справку по
## usethis::use_description(), чтобы узнать, как задать в R некоторые ваши
## данные автора по умолчанию.

## Добавьте файлы для разработки пакета из biocthis. Эти скрипты также доступны
## на других языках, например на английском (en), с помощью кода ниже.
## Список всех языков см. в ?biocthis::use_bioc_pkg_templates.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Переходите к следующему шагу: настройка Git и GitHub для вашего пакета
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Этот шаблон создан с помощью https://lcolladotor.github.io/biocthis/
