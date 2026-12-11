## Пропустили предыдущий шаг? Тот, где вы создаёте свой пакет
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## **********************
## Настройка Git и GitHub
## **********************

## Подробное объяснение каждого шага этого скрипта (на английском) см. по ссылке
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Обратите внимание, что Bioconductor не допускает файлы *.Rproj,
## поэтому прежде всего их нужно добавить в игнорируемые
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Согласитесь сделать commit, а затем перезапустить RStudio
## Если у вас не установлен git, вам очень пригодится книга
## "Happy Git and GitHub for the useR" на https://happygitwithr.com/.

## После перезапуска нужно переименовать основной branch Git в "devel",
## так как это новый стандарт в Bioconductor. Вы можете пропустить этот шаг,
## но тогда позже вам придётся использовать более сложные команды.
## Поэтому мы настоятельно рекомендуем использовать branch Git "devel"!
usethis::git_default_branch_rename(to = "devel")

## Теперь подключим ваш локальный репозиторий git к GitHub. Возможно, вы
## захотите использовать аргументы `organisation` и `private`
args(usethis::use_github)

## Если вы запускаете use_github() впервые, возможно, вам также придётся
## запустить:
usethis::gh_token_help()
## Команда выше предложит вам прочитать подробнее на
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## где собраны последние рекомендации авторов usethis по настройке
## подключения R к GitHub.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Введите ваш token GitHub, а не пароль! Иначе вы можете столкнуться
## с этой проблемой: https://github.com/r-lib/usethis/issues/1347

## В некоторых ситуациях gitcreds::gitcreds_set() может не работать. Например,
## gitcreds::gitcreds_set() не поддерживается в Linux, как обсуждается в
## https://github.com/r-lib/gitcreds/issues/29. В таких случаях вам придётся
## использовать старый способ: отредактировать файл .Renviron, добавив
## содержимое вроде следующего (обратите внимание на пустую строку в конце!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Затем перезапустите сессию R.
rstudioapi::restartSession()
## Сейчас редактировать .Renviron настоятельно не рекомендуется, так как
## в нём ваш персональный token доступа (PAT) GitHub хранится в виде простого
## текста, а не более безопасным способом, который предоставляет gitcreds.

## Теперь запустите use_github()
usethis::use_github()
## Следуйте всем подсказкам, например, выполните в терминале:
## git push --set-upstream origin devel

## Переходите к следующему шагу: настройка основных файлов вашего пакета
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Этот шаблон создан с помощью https://lcolladotor.github.io/biocthis/
