## آیا مرحله‌ی قبل را از دست داده‌اید؟ همان مرحله‌ای که فایل‌های اصلی بسته‌ی R
## را راه‌اندازی کردید.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## ****************************************************
## پیش از یک git commit، کد بسته‌ی خود را به‌روز کنید
## ****************************************************

## برای توضیح مفصل هر مرحله از این اسکریپت (به زبان انگلیسی)، این صفحه را ببینید:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## سبک کد بسته‌ی خود را به‌طور خودکار به قالبی سازگار با Bioconductor
## تغییر دهید
## توجه کنید که می‌توانید این تابع را همراه با دکمه‌ی "Reformat code" در RStudio
## در منوی کشویی عصای جادویی به کار ببرید. میان‌بر صفحه‌کلید آن چنین است:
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

## فایل‌های مستندات را دوباره بسازید
devtools::document()

## شاید لازم باشد README.md را هم با رندر دوباره‌ی فایل README.Rmd
## به‌روز کنید.
devtools::build_readme()

## پس از هر انتشار جدید Bioconductor (معمولاً در آوریل و اکتبر)، ببینید
## چه چیزی را ممکن است لازم باشد به‌روز کنید (معمولاً هیچ چیز):
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## این الگو با استفاده از https://lcolladotor.github.io/biocthis/ ساخته شده است
