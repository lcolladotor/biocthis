## ********************
## R paketini oluşturun
## ********************

## Bu betikteki her adımın ayrıntılı açıklaması (İngilizce) için bakın:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#create-pkg

## Başlamak için R'yi https://cran.r-project.org/ adresinden
## ve RStudio Desktop'u https://posit.co/download/rstudio-desktop/ adresinden
## kurun. İkisi de ücretsizdir.

## Ardından RStudio'yu açın; çalıştıracağınız kod etkileşimli olduğu için en
## iyi RStudio içinde çalışır.

## Daha sonra birkaç R paketi kurmanız gerekebilir. Bunu, yalnızca henüz
## sahip olmadığınız paketleri kuran aşağıdaki kodla yapabilirsiniz:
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
## BiocManager paketleri hem CRAN'dan hem de Bioconductor'dan kurar. Zaten
## sahip olduğunuz paketlerin güncel olup olmadığını kontrol etmek için şunu
## kullanın:
BiocManager::valid()
## biocthis'in GitHub'daki geliştirme sürümünü istemeniz durumunda
# BiocManager::install("lcolladotor/biocthis")

## Bu paketlerin ne işe yaradığına dair çok kısa bir özet:
## * available: paketinizin adını kontrol etmek için
## * BiocCheck: paketinizin Bioconductor yönergelerine uyup uymadığını
##   kontrol etmek için
## * BiocManager: Bioconductor paketlerini kurmak için
## * BiocStyle: vignette'inize stil vermek ve diğer paketlere bağlantı
##   vermek için
## * devtools: R paketleri geliştirmek için
## * knitr: vignette'inizi oluşturmak için
## * pkgdown: güzel dokümantasyon web siteleri oluşturmak için
## * RefManageR: paketinizin vignette'inde başka paketlere atıf yapmak için
## * rmarkdown: README.md dosyasını oluşturmak ve vignette'inizi işlemek için
## * rstudioapi: RStudio'da dosyalar arasında gezinmek için
## * sessioninfo: R oturumunuz hakkında, sizin ve kullanıcılarınız için
##   yararlı ayrıntılı bilgi almak için
## * usethis: R paketi çalışmanıza hızlı bir başlangıç yaptıracak şablonlar
##   oluşturmak için


## Paket adlarının uyması gereken bazı kurallar vardır. Şunu da
## kullanabilirsiniz:
available::available("{{Package}}")
## Böylece paketinizin adının başkası tarafından kullanılmadığını ve farkında
## olmayabileceğiniz bir anlamı olmadığını kontrol edebilirsiniz.

usethis::create_package("{{Package}}")
## Bu, RStudio'da yeni bir pencere açar

## Not: Sık sık paket oluşturuyorsanız, bazı yazar bilgilerinizi R'de
## varsayılan olarak nasıl ayarlayacağınızı öğrenmek için
## usethis::use_description() yardım dosyasına bakın.

## biocthis'ten paket geliştirme dosyalarını ekleyin. Bu betikler, aşağıdaki
## kodla İngilizce (en) gibi başka dillerde de kullanılabilir. Tüm diller için
## ?biocthis::use_bioc_pkg_templates sayfasına bakın.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## Sonraki adıma geçin: paketiniz için Git ve GitHub'ı kurma
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## Bu şablon https://lcolladotor.github.io/biocthis/ kullanılarak yapılmıştır
