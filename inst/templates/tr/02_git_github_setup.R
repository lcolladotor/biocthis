## Önceki adımı atladınız mı? Paketinizi oluşturmakla ilgili olanı
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## *********************
## Git ve GitHub'ı kurun
## *********************

## Bu betikteki her adımın ayrıntılı açıklaması (İngilizce) için bakın:
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## Bioconductor'ın *.Rproj dosyalarına izin vermediğini unutmayın,
## bu yüzden her şeyden önce bu dosyaları yok saymamız gerekiyor
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Commit'i yapmayı, ardından RStudio'yu yeniden başlatmayı seçin
## Bilgisayarınızda git kurulu değilse, https://happygitwithr.com/ adresindeki
## "Happy Git and GitHub for the useR" kaynağını okumak size çok yardımcı
## olacaktır.

## Yeniden başlatmanın ardından, Bioconductor'daki yeni standart bu olduğu için
## varsayılan Git branch'ini "devel" olarak değiştirmemiz gerekiyor. Bu adımı
## atlamayı seçebilirsiniz, ancak ileride daha karmaşık komutlarla uğraşmak
## zorunda kalırsınız. Bu yüzden "devel" Git branch'ini kullanmanızı
## şiddetle öneririz!
usethis::git_default_branch_rename(to = "devel")

## Ardından yerel git deponuzu GitHub'a bağlayarak devam ediyoruz.
## `organisation` ve `private` argümanlarını kullanmak isteyebilirsiniz
args(usethis::use_github)

## use_github()'ı ilk kez çalıştırıyorsanız, şunu da çalıştırmanız gerekebilir:
usethis::gh_token_help()
## Yukarıdaki komut, şu adreste daha fazlasını okumanızı önerecektir:
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## Bu sayfa, R ile GitHub arasındaki bağlantıyı yapılandırmak için usethis
## yazarlarının en güncel önerilerini içerir.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Parolanızı değil, GitHub token'ınızı yazın! Aksi halde şu sorunla
## karşılaşabilirsiniz: https://github.com/r-lib/usethis/issues/1347

## Bazı durumlarda gitcreds::gitcreds_set() çalışmayabilir. Örneğin,
## https://github.com/r-lib/gitcreds/issues/29 adresinde tartışıldığı gibi
## gitcreds::gitcreds_set() Linux'ta desteklenmez. Bu durumlarda,
## .Renviron dosyanızı aşağıdaki gibi bir içerikle düzenlediğiniz eski
## yönteme başvurmanız gerekir (sondaki boş satıra dikkat edin!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Ardından R oturumunuzu yeniden başlatın.
rstudioapi::restartSession()
## .Renviron dosyasını düzenlemek artık kesinlikle önerilmiyor, çünkü bu
## yöntem GitHub kişisel erişim token'ınızı (PAT), gitcreds'in sunduğu daha
## güvenli yaklaşım yerine düz metin olarak saklar.

## Şimdi use_github()'ı çalıştırın
usethis::use_github()
## Karşınıza çıkan yönergeleri izleyin; örneğin terminalde şunu çalıştırın:
## git push --set-upstream origin devel

## Sonraki adıma geçin: paketinizin temel dosyalarını ayarlama
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Bu şablon https://lcolladotor.github.io/biocthis/ kullanılarak yapılmıştır
