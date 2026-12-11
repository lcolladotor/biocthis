## Önceki adımı atladınız mı? Git ve GitHub'ı kurmakla ilgili olanı
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ***********************************************************
## Bioconductor uyumlu paketinizin temel dosyalarını ayarlayın
## ***********************************************************

## Bu betikteki her adımın ayrıntılı açıklaması (İngilizce) için bakın:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#core-files

## Paketinizin DESCRIPTION dosyasını düzenleyin
## Ayrıntılar için https://r-pkgs.org/description.html adresine
## ve http://contributions.bioconductor.org/description.html adresine bakın

## Bir örnek için
## https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION adresine
## bakın.

## En azından sürümü 0.99.0 (veya daha düşük) olarak değiştirmek
## isteyeceksiniz, çünkü Bioconductor'da kullanmanız gereken sürüm numarası
## budur.

## biocViews alanını da eklemek isteyeceksiniz, örneğin:
## biocViews: Software

## Birçok Bioconductor paketi şu lisansı kullanır:
## license: Artistic-2.0

## Paketin atıf bilgileri oluşturulurken kullanılan Date alanını da eklemek
## isteyebilirsiniz. YYYY-AA-GG biçimini kullanın. Örneğin:
## Date: 2020-04-29

## Bu fonksiyon tüm bu varsayılanları sizin için ayarlar
biocthis::use_bioc_description()
## Yine de bazı kısımlarını elle düzenlemeniz gerekir
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## README.Rmd dosyanızı oluşturun
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## Gerektiği gibi düzenleyin. Paketinizi devtools::build() ile ya da şu
## RStudio klavye kısayoluyla da kurmak isteyebilirsiniz:
## macOS: command + shift + B
## Windows: control + shift + B

## README.md dosyasını oluşturmak için README.Rmd dosyanızdaki `knit`
## düğmesine tıklayın.

## Bir NEWS.md dosyası ekleyin
## Bioconductor'daki NEWS dosyaları hakkında daha fazla ayrıntı için
## http://bioconductor.org/developers/package-guidelines/#news adresine bakın.
biocthis::use_bioc_news_md()

## Kullanıcılar ve katkıda bulunanlar için bilgi ekleyin
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## README.Rmd dosyasına rozetler (badges) ekleyin
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## NOT: Bioconductor paketiniz bir deney verisi, anotasyon ya da workflow
## paketiyse, oluşan rozeti düzenlemeniz gerekir!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## Testleri etkinleştirin
usethis::use_testthat()
usethis::use_test("example_test") ## covr'ı çalıştırmak için en az bir test gerekir
usethis::use_coverage()

## README.md dosyanızı güncellemek için README.Rmd dosyanızı yeniden knit edin
devtools::build_readme()

## Bir vignette şablonu ekleyin. Başlığı İngilizcedir, çünkü Bioconductor
## paketlerinin dokümantasyonu İngilizcedir.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## Paketiniz veri içerecekse, önce
## https://contributions.bioconductor.org/data.html adresindeki Bioconductor
## yönergelerine bakın. Ardından verilerinizi nasıl oluşturduğunuzu
## belgeleyen bir betiği inst/scripts/ içinde oluşturun; bu betik,
## DESCRIPTION dosyanızda LazyData: true ayarlamadan verileri data/ içine
## kaydederek bitmelidir:
# biocthis::use_bioc_data_raw("my_data")

## Paketinizi kontrol etmek için Bioconductor uyumlu bir GitHub Actions
## workflow'u ekleyin. Bu, betiğin geri kalanıyla uyumlu pkgdown ve testthat
## adımlarını etkinleştirir.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## https://github.com/{{github_spec_lowercase}}/settings/actions adresine gidip
## şunu etkinleştirmeniz gerekecek:
## > Workflow permissions > Read and write permissions
## Ardından bu betikteki talimatlara devam etmeden önce "Save" düğmesine
## tıklayın.

## biocthis::use_bioc_github_action() tüm bu seçenekler için argümanlara
## sahip olsa da, bunları kaçırdıysanız ve:
## * paketinizde testthat testleri yoksa, şunu kullanın: has_testthat = 'false'
## * covr adımını çalıştırmak istemiyorsanız, şunu kullanın: run_covr = 'false'
## * pkgdown kullanmak istemiyorsanız, şunu kullanın: run_pkgdown = 'false'
## * docker imajı oluşturmak istemiyorsanız, şunu kullanın: run_docker = 'false'
## * yalnızca bazı işletim sistemlerinde test etmek istiyorsanız, check_os'u
##   düzenleyin, örneğin: check_os = 'linux' (varsayılan:
##   'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## Global git yapılandırmanızı ayarlayın
usethis::edit_git_config()
## GitHub hesabınızla eşleşen bilgileri kullanın
## Örnek içerik (4 boşluk girinti):
# [user]
#     name = Adınız Soyadınız
#     email = e.postaniz@bir.yer.com
#

## pkgdown css dosyanızı ayarlayın
biocthis::use_bioc_pkgdown_css()

## Dokümantasyon web sitesini oluşturmadan önce paketinizi yerel olarak kurun
devtools::install()

## ************************* UYARI BAŞLANGICI *******************************
## UYARI: Bu sonraki fonksiyonu çalıştırmadan önce git commit yapın!
## Aksi halde çalışmanızı kaybedebilirsiniz!!!
## ************************* UYARI SONU *************************************
##
## GitHub Actions'tan gelen otomatik güncellemelerin çalışması için pkgdown
## ile en az bir kez yerel olarak yayınlayın (deploy). Bu, GitHub deponuzda
## gh-pages branch'ini pkgdown'ın tanıyacağı ve daha sonra kullanabileceği
## şekilde oluşturur.
pkgdown::deploy_to_branch() ## Bunu çalıştırmadan önce yukarıdaki UYARIYI okuyun!

## Paket geliştirme hakkında daha fazla ayrıntı için bakın:
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## Sonraki adıma geçin: "git commit" öncesinde paketinizin kodunu güncelleme
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## Bu şablon https://lcolladotor.github.io/biocthis/ kullanılarak yapılmıştır
