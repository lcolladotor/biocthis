## Пропустили предыдущий шаг? Тот, где вы настраиваете Git и GitHub
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ********************************************************
## Настройка основных файлов вашего пакета для Bioconductor
## ********************************************************

## Подробное объяснение каждого шага этого скрипта (на английском) см. по ссылке
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Отредактируйте файл DESCRIPTION вашего пакета
## Подробности см. на https://r-pkgs.org/description.html
## а также на http://contributions.bioconductor.org/description.html

## См. https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## в качестве примера.

## Как минимум, вам нужно изменить версию на 0.99.0 (или ниже), так как именно
## этот номер версии нужно использовать в Bioconductor.

## Также вам нужно добавить поле biocViews, например:
## biocViews: Software

## Многие пакеты Bioconductor используют следующую лицензию:
## license: Artistic-2.0

## Возможно, вы также захотите добавить поле Date, которое используется при
## создании информации для цитирования пакета. Используйте формат ГГГГ-ММ-ДД.
## Например:
## Date: 2020-04-29

## Эта функция задаёт все эти значения по умолчанию за вас
biocthis::use_bioc_description()
## Однако некоторые части всё равно нужно отредактировать вручную
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## Создайте файл README.Rmd
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Отредактируйте его по необходимости. Возможно, вы также захотите установить
## свой пакет с помощью devtools::build() или сочетания клавиш RStudio:
## macOS: command + shift + B
## Windows: control + shift + B

## Нажмите кнопку `knit` в файле README.Rmd, чтобы создать файл
## README.md.

## Добавьте файл NEWS.md
## Подробнее о файлах NEWS в Bioconductor см.
## http://bioconductor.org/developers/package-guidelines/#news
biocthis::use_bioc_news_md()

## Добавьте информацию для пользователей и участников проекта
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## Добавьте бейджи в файл README.Rmd
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## ПРИМЕЧАНИЕ: если ваш пакет Bioconductor — это пакет экспериментальных
## данных, аннотаций или workflow, вам нужно будет отредактировать бейджи!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Включите тесты
usethis::use_testthat()
usethis::use_test("example_test") ## Для запуска covr нужен хотя бы один тест
usethis::use_coverage()

## Заново выполните knit файла README.Rmd, чтобы обновить файл README.md
devtools::build_readme()

## Добавьте шаблон виньетки. Её заголовок на английском, так как документация
## пакетов Bioconductor пишется на английском.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Если ваш пакет будет включать данные, сначала ознакомьтесь с правилами
## Bioconductor на https://contributions.bioconductor.org/data.html. Затем
## создайте в inst/scripts/ скрипт, документирующий, как вы создали данные,
## который в конце сохраняет их в data/, не задавая LazyData: true в вашем
## файле DESCRIPTION:
# biocthis::use_bioc_data_raw("my_data")

## Добавьте совместимый с Bioconductor workflow GitHub Actions для проверки
## вашего пакета. Это включает шаги pkgdown и testthat, соответствующие
## остальной части этого скрипта.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## Вам нужно будет перейти на
## https://github.com/{{github_spec_lowercase}}/settings/actions
## и включить:
## > Workflow permissions > Read and write permissions
## Затем нажмите "Save", прежде чем продолжить выполнять инструкции скрипта.

## Хотя у biocthis::use_bioc_github_action() есть аргументы для всех этих
## параметров, если вы их пропустили и:
## * в вашем пакете нет тестов testthat, используйте: has_testthat = 'false'
## * вы не хотите запускать шаг covr, используйте: run_covr = 'false'
## * вы не хотите использовать pkgdown, используйте: run_pkgdown = 'false'
## * вы не хотите собирать образ docker, используйте: run_docker = 'false'
## * вы хотите тестировать только на некоторых операционных системах,
##   отредактируйте check_os, например: check_os = 'linux' (по умолчанию
##   'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Настройте глобальную конфигурацию git
usethis::edit_git_config()
## Используйте данные, соответствующие вашему аккаунту GitHub
## Пример содержимого (отступ в 4 пробела):
# [user]
#     name = Ваше полное имя
#     email = your.email@somewhere.com
#

## Настройте css-файл для pkgdown
biocthis::use_bioc_pkgdown_css()

## Установите пакет локально перед сборкой сайта с документацией
devtools::install()

## ************************* НАЧАЛО ПРЕДУПРЕЖДЕНИЯ ****************************
## ПРЕДУПРЕЖДЕНИЕ: сделайте git commit перед запуском следующей функции!
## Иначе вы можете потерять свою работу!!!
## ************************* КОНЕЦ ПРЕДУПРЕЖДЕНИЯ *****************************
##
## Выполните развёртывание с pkgdown хотя бы один раз локально, чтобы работали
## автоматические обновления из GitHub Actions. Это создаёт branch gh-pages
## в вашем репозитории GitHub так, чтобы pkgdown распознал его и мог
## использовать в дальнейшем.
pkgdown::deploy_to_branch() ## Перед запуском прочитайте ПРЕДУПРЕЖДЕНИЕ выше!

## Подробнее о разработке пакетов см.:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Переходите к следующему шагу: обновление кода пакета перед "git commit"
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Этот шаблон создан с помощью https://lcolladotor.github.io/biocthis/
