## آیا مرحله‌ی قبل را از دست داده‌اید؟ همان مرحله‌ای که بسته‌تان را ساختید
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## ************************************
## راه‌اندازی Git و GitHub برای بسته‌ی شما
## ************************************

## برای توضیح مفصل هر مرحله از این اسکریپت (به زبان انگلیسی)، این صفحه را ببینید:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## توجه کنید که Bioconductor اجازه‌ی فایل‌های *.Rproj را نمی‌دهد،
## پس باید پیش از هر کار دیگری آنها را نادیده بگیریم
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## گزینه‌ی ساختن commit را انتخاب کنید و سپس گزینه‌ی راه‌اندازی دوباره‌ی RStudio را
## اگر git را نصب نکرده‌اید، احتمالاً خواندن کتاب "Happy Git and GitHub for the useR"
## در نشانی https://happygitwithr.com/ برایتان بسیار مفید خواهد بود.

## پس از راه‌اندازی دوباره، باید branch پیش‌فرض Git را به "devel" تغییر دهیم،
## چون این استاندارد جدید در Bioconductor است. می‌توانید این مرحله را نادیده بگیرید،
## اما بعداً مجبور خواهید شد با دستورهای پیچیده‌تری سروکار داشته باشید. پس
## اکیداً توصیه می‌کنیم که از branch با نام "devel" در Git استفاده کنید!
usethis::git_default_branch_rename(to = "devel")

## سپس مخزن محلی git شما را به GitHub متصل می‌کنیم. شاید بخواهید
## از آرگومان‌های `organisation` و `private` استفاده کنید
args(usethis::use_github)

## اگر اولین بار است که use_github() را اجرا می‌کنید، شاید لازم باشد این را هم اجرا کنید:
usethis::gh_token_help()
## دستور بالا به شما پیشنهاد می‌کند که در این صفحه بیشتر بخوانید:
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## که جدیدترین توصیه‌های نویسندگان usethis را برای پیکربندی اتصال R
## به GitHub در بر دارد.
usethis::create_github_token()
gitcreds::gitcreds_set()
## دقت کنید که token خود در GitHub را وارد کنید، نه گذرواژه‌تان را! وگرنه ممکن است
## با این مشکل روبه‌رو شوید: https://github.com/r-lib/usethis/issues/1347

## در برخی موقعیت‌ها ممکن است gitcreds::gitcreds_set() کار نکند. برای مثال،
## تابع gitcreds::gitcreds_set() روی Linux پشتیبانی نمی‌شود، همان‌طور که در
## https://github.com/r-lib/gitcreds/issues/29 بحث شده است. در این موقعیت‌ها
## باید به workflow قدیمی یعنی ویرایش فایل .Renviron خود تکیه کنید، با محتوایی
## مانند این (به خط خالی در انتها توجه کنید!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## سپس جلسه‌ی R خود را دوباره راه‌اندازی کنید.
rstudioapi::restartSession()
## اکنون به‌هیچ‌وجه توصیه نمی‌شود فایل .Renviron را ویرایش کنید، چون
## این کار token دسترسی شخصی (PAT) شما در GitHub را به‌صورت متن ساده ذخیره
## می‌کند، به‌جای اینکه از روش امن‌تری که gitcreds فراهم می‌کند استفاده شود.

## اکنون use_github() را اجرا کنید
usethis::use_github()
## هر درخواستی را که نمایش داده شد دنبال کنید، مثلاً اجرای این دستور در ترمینال:
## git push --set-upstream origin devel

## به مرحله‌ی بعد بروید: راه‌اندازی فایل‌های اصلی بسته‌ی شما
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## این الگو با استفاده از https://lcolladotor.github.io/biocthis/ ساخته شده است
