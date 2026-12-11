## Пропустили предыдущий шаг? Тот, где вы настраиваете основные файлы
## пакета R.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## **********************************************
## Обновление кода вашего пакета перед git commit
## **********************************************

## Подробное объяснение каждого шага этого скрипта (на английском) см. по ссылке
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Автоматически измените стиль кода вашего пакета на формат, совместимый
## с Bioconductor
## Обратите внимание, что эту функцию можно сочетать с кнопкой RStudio
## "Reformat code" в выпадающем меню с волшебной палочкой. Сочетание клавиш:
## macOS: shift + command + A
## Windows: shift + control + A
styler::style_pkg(transformers = biocthis::bioc_style())
styler::style_dir(usethis::proj_path("dev"), transformers = biocthis::bioc_style())
styler::style_dir(
    usethis::proj_path("vignettes"),
    transformers = biocthis::bioc_style(),
    filetype = "Rmd"
)
styler::style_file(usethis::proj_path("README.Rmd"), transformers = biocthis::bioc_style())

## Заново создайте файлы документации
devtools::document()

## Возможно, вам также нужно обновить README.md, заново отрендерив файл
## README.Rmd.
devtools::build_readme()

## После нового релиза Bioconductor (обычно в апреле и октябре) проверьте,
## что вам может понадобиться обновить (обычно ничего), на
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Этот шаблон создан с помощью https://lcolladotor.github.io/biocthis/
