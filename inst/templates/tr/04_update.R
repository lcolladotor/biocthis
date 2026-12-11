## Önceki adımı atladınız mı? R paketinizin temel dosyalarını ayarlamakla
## ilgili olanı.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## *******************************************************
## Bir git commit öncesinde paketinizin kodunu güncelleyin
## *******************************************************

## Bu betikteki her adımın ayrıntılı açıklaması (İngilizce) için bakın:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#update

## Paketinizdeki kodun stilini otomatik olarak Bioconductor uyumlu bir biçime
## yeniden düzenleyin
## Bu fonksiyonu, RStudio'daki sihirli değnek açılır menüsünde bulunan
## "Reformat code" düğmesiyle birlikte kullanabileceğinizi unutmayın.
## Klavye kısayolu:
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

## Dokümantasyon dosyalarını yeniden oluşturun
devtools::document()

## README.Rmd dosyasını yeniden işleyerek (render) README.md dosyasını da
## güncellemeniz gerekebilir.
devtools::build_readme()

## Yeni bir Bioconductor sürümünden sonra (genellikle nisan ve ekim
## aylarında), neyi güncellemeniz gerekebileceğini (genellikle hiçbir şey)
## şu adreste kontrol edin:
## https://lcolladotor.github.io/biocthis/articles/biocthis.html#after-a-new-bioconductor-release

## Bu şablon https://lcolladotor.github.io/biocthis/ kullanılarak yapılmıştır
