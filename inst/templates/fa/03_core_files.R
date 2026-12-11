## آیا مرحله‌ی قبل را از دست داده‌اید؟ همان مرحله‌ای که Git و GitHub را راه‌اندازی کردید
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ********************************************************************
## فایل‌های اصلی بسته‌ی سازگار با Bioconductor خود را راه‌اندازی کنید
## ********************************************************************

## برای توضیح مفصل هر مرحله از این اسکریپت (به زبان انگلیسی)، این صفحه را ببینید:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## فایل DESCRIPTION بسته‌ی خود را ویرایش کنید
## برای جزئیات بیشتر، این صفحه‌ها را ببینید:
## https://r-pkgs.org/description.html
## http://contributions.bioconductor.org/description.html

## یک نمونه را می‌توانید در این نشانی ببینید:
## https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION

## دست‌کم باید نسخه را به 0.99.0 (یا کمتر) تغییر دهید، چون این همان شماره‌ی
## نسخه‌ای است که برای Bioconductor باید از آن استفاده کنید.

## همچنین باید فیلد biocViews را اضافه کنید، برای مثال:
## biocViews: Software

## بسیاری از بسته‌های Bioconductor از مجوز زیر استفاده می‌کنند:
## license: Artistic-2.0

## شاید بخواهید فیلد Date را هم اضافه کنید که هنگام ساختن اطلاعات استناد به
## بسته از آن استفاده می‌شود. از قالب YYYY-MM-DD استفاده کنید. برای مثال:
## Date: 2020-04-29

## این تابع همه‌ی این مقادیر پیش‌فرض را برایتان تنظیم می‌کند
biocthis::use_bioc_description()
## با این حال، هنوز باید بخش‌هایی از آن را دستی ویرایش کنید
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## فایل README.Rmd خود را بسازید
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## آن را به‌دلخواه ویرایش کنید. شاید بخواهید بسته‌تان را هم با تابع
## devtools::build() یا با میان‌بر صفحه‌کلید RStudio نصب کنید:
## macOS: command + shift + B
## Windows: control + shift + B

## روی دکمه‌ی `knit` در فایل README.Rmd خود کلیک کنید تا فایل README.md
## ساخته شود.

## یک فایل NEWS.md اضافه کنید
## برای جزئیات بیشتر درباره‌ی فایل‌های NEWS در Bioconductor، این صفحه را ببینید:
## http://bioconductor.org/developers/package-guidelines/#news
biocthis::use_bioc_news_md()

## اطلاعاتی برای کاربران و مشارکت‌کنندگان اضافه کنید
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## نشان‌ها (badges) را به فایل README.Rmd اضافه کنید
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## نکته: اگر بسته‌ی Bioconductor شما یک بسته‌ی داده‌های آزمایشی، حاشیه‌نویسی
## یا یک workflow است، باید نشان ساخته‌شده را ویرایش کنید!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## استفاده از آزمون‌ها (tests) را فعال کنید
usethis::use_testthat()
usethis::use_test("example_test") ## برای اجرای covr دست‌کم به یک آزمون نیاز دارید
usethis::use_coverage()

## فایل README.Rmd را دوباره knit کنید تا فایل README.md به‌روز شود
devtools::build_readme()

## یک الگوی وینیت (vignette) اضافه کنید. عنوان آن به انگلیسی است، چون
## مستندات بسته‌های Bioconductor به زبان انگلیسی است.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## اگر بسته‌ی شما داده هم خواهد داشت، ابتدا راهنمای Bioconductor را در
## https://contributions.bioconductor.org/data.html ببینید. سپس یک اسکریپت در
## inst/scripts/ بسازید تا نحوه‌ی ساختن داده‌هایتان را مستند کنید؛ این اسکریپت
## در پایان داده‌ها را در data/ ذخیره می‌کند، بدون تنظیم LazyData: true در
## فایل DESCRIPTION شما:
# biocthis::use_bioc_data_raw("my_data")

## یک workflow از GitHub Actions سازگار با Bioconductor برای بررسی بسته‌تان
## اضافه کنید. این کار مراحل pkgdown و testthat را که با بقیه‌ی این اسکریپت
## هماهنگ هستند فعال می‌کند.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## باید به نشانی https://github.com/{{github_spec_lowercase}}/settings/actions
## بروید و این گزینه را فعال کنید:
## > Workflow permissions > Read and write permissions
## سپس پیش از ادامه‌ی دستورالعمل‌های این اسکریپت، روی "Save" کلیک کنید.

## تابع biocthis::use_bioc_github_action() برای همه‌ی این گزینه‌ها آرگومان دارد،
## اما اگر آنها را از قلم انداخته‌اید و:
## * بسته‌ی شما آزمون testthat ندارد: از has_testthat = 'false' استفاده کنید
## * نمی‌خواهید مرحله‌ی covr اجرا شود: از run_covr = 'false' استفاده کنید
## * نمی‌خواهید از pkgdown استفاده کنید: از run_pkgdown = 'false' استفاده کنید
## * نمی‌خواهید ایمیج docker بسازید: از run_docker = 'false' استفاده کنید
## * می‌خواهید فقط روی برخی سیستم‌عامل‌ها آزمایش کنید: check_os را ویرایش کنید، مثلاً
##   check_os = 'linux' (پیش‌فرض 'linux, macOS, windows' است)
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## پیکربندی سراسری git خود را تنظیم کنید
usethis::edit_git_config()
## از اطلاعاتی استفاده کنید که با حساب GitHub شما مطابقت دارد
## نمونه‌ی محتوا (با تورفتگی 4 فاصله):
# [user]
#     name = Your Full Name
#     email = your.email@somewhere.com
#

## فایل css مربوط به pkgdown را تنظیم کنید
biocthis::use_bioc_pkgdown_css()

## پیش از ساختن وب‌سایت مستندات، بسته‌ی خود را به‌صورت محلی نصب کنید
devtools::install()

## ************************* شروع هشدار *********************************
## هشدار: پیش از اجرای تابع بعدی، یک git commit انجام دهید!
## وگرنه ممکن است کارتان از دست برود!!!
## ************************* پایان هشدار ********************************
##
## دست‌کم یک بار به‌صورت محلی با pkgdown منتشر (deploy) کنید تا به‌روزرسانی‌های
## خودکار از طریق GitHub Actions کار کنند. این کار branch با نام gh-pages را در
## مخزن GitHub شما طوری می‌سازد که pkgdown آن را بشناسد و بتواند بعداً از آن
## استفاده کند.
pkgdown::deploy_to_branch() ## پیش از اجرای این دستور، هشدار بالا را بخوانید!

## برای جزئیات بیشتر درباره‌ی توسعه‌ی بسته‌ها، این منابع را ببینید:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## به مرحله‌ی بعد بروید: پیش از یک "git commit"، کد بسته‌تان را به‌روز کنید
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## این الگو با استفاده از https://lcolladotor.github.io/biocthis/ ساخته شده است
