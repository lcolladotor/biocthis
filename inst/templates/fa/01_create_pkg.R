## ********************
## بسته‌ی R را بسازید
## ********************

## برای توضیح مفصل هر مرحله از این اسکریپت (به زبان انگلیسی)، این صفحه را ببینید:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## برای شروع، R را از https://cran.r-project.org/ نصب کنید
## و RStudio Desktop را از https://posit.co/download/rstudio-desktop/ نصب کنید.
## هر دو را می‌توانید رایگان نصب کنید.

## سپس RStudio را باز کنید، چون کدی که اجرا می‌کنید به دلیل تعاملی بودن،
## در محیط RStudio بهتر کار می‌کند.

## سپس ممکن است لازم باشد چندین بسته‌ی R را نصب کنید که می‌توانید با کد زیر
## این کار را انجام دهید؛ این کد فقط بسته‌هایی را نصب می‌کند که هنوز ندارید:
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
## بسته‌ی BiocManager بسته‌ها را هم از CRAN و هم از Bioconductor نصب می‌کند.
## برای بررسی اینکه بسته‌هایی که از قبل داشتید به‌روز هستند یا نه، این را اجرا کنید:
BiocManager::valid()
## اگر نسخه‌ی در حال توسعه‌ی biocthis را از GitHub می‌خواهید
# BiocManager::install("lcolladotor/biocthis")

## در اینجا خلاصه‌ای بسیار کوتاه از کاربرد این بسته‌ها آمده است:
## * available: برای بررسی نام بسته‌ی شما
## * BiocCheck: برای بررسی اینکه بسته‌ی شما از راهنماهای Bioconductor پیروی می‌کند
## * BiocManager: برای نصب بسته‌های Bioconductor
## * BiocStyle: برای سبک‌دهی به وینیت (vignette) شما و پیوند دادن به بسته‌های دیگر
## * devtools: برای توسعه‌ی بسته‌های R
## * knitr: برای ساختن وینیت شما
## * pkgdown: برای ساختن وب‌سایت‌های زیبا برای مستندات
## * RefManageR: برای ارجاع به منابع در وینیت بسته‌ی شما
## * rmarkdown: برای ساختن فایل README.md و پردازش وینیت شما
## * rstudioapi: برای اینکه در RStudio بین فایل‌ها جابه‌جا شوید
## * sessioninfo: برای اطلاعات دقیق درباره‌ی جلسه‌ی R، که برای شما و
##   کاربرانتان مفید است
## * usethis: برای ساختن الگوهایی که کار روی بسته‌ی R شما را
##   به‌سرعت راه می‌اندازند


## نام بسته‌ها قواعدی دارد. همچنین می‌توانید از این دستور استفاده کنید:
available::available("{{Package}}")
## تا بررسی کنید که نام بسته‌ی شما قبلاً گرفته نشده باشد و معنایی نداشته باشد
## که ممکن است از آن بی‌خبر باشید.

usethis::create_package("{{Package}}")
## این دستور یک پنجره‌ی جدید در RStudio باز می‌کند

## نکته: اگر زیاد بسته می‌سازید، برای اطلاعات بیشتر درباره‌ی تنظیم برخی مقادیر
## پیش‌فرض نویسنده در R، صفحه‌ی راهنمای تابع usethis::use_description() را
## ببینید.

## فایل‌های توسعه‌ی بسته را از biocthis اضافه کنید. این اسکریپت‌ها به زبان‌های
## دیگری مانند انگلیسی (en) نیز در دسترس هستند و با کد زیر می‌توانید آنها را بگیرید.
## برای دیدن همه‌ی زبان‌ها، راهنمای ?biocthis::use_bioc_pkg_templates را ببینید.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## به مرحله‌ی بعد بروید: راه‌اندازی Git و GitHub برای بسته‌ی شما
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## این الگو با استفاده از https://lcolladotor.github.io/biocthis/ ساخته شده است
