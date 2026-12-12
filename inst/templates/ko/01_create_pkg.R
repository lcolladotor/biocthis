## ********************
## R 패키지 만들기
## ********************

## 이 스크립트의 각 단계에 대한 자세한 설명은 다음을 참고하세요.
## https://lcolladotor.github.io/biocthis/articles/ko/biocthis_dev_scripts_ko.html#create-pkg

## 먼저 https://cran.r-project.org/ 에서 R을,
## https://posit.co/download/rstudio-desktop/ 에서 RStudio Desktop을
## 설치하세요. 둘 다 무료로 설치할 수 있습니다.

## 다음으로 RStudio를 여세요. 앞으로 실행할 코드는 대화형이므로
## RStudio 안에서 실행하는 것이 가장 좋습니다.

## 다음으로 여러 R 패키지를 설치해야 할 수도 있습니다. 다음 코드는
## 아직 설치하지 않은 패키지만 설치합니다.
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
## BiocManager는 CRAN과 Bioconductor 양쪽에서 패키지를 설치합니다. 이미 설치된
## 패키지가 최신 버전인지 확인하려면 다음을 사용하세요.
BiocManager::valid()
## GitHub에서 biocthis의 개발 버전을 설치하고 싶다면
# BiocManager::install("lcolladotor/biocthis")

## 이 패키지들의 용도를 간단히 정리하면 다음과 같습니다.
## * available: 패키지 이름을 확인합니다
## * BiocCheck: 패키지가 Bioconductor 가이드라인을 따르는지 확인합니다
## * BiocManager: Bioconductor 패키지를 설치합니다
## * BiocStyle: vignette의 스타일을 꾸미고 다른 패키지로 링크합니다
## * devtools: R 패키지를 개발합니다
## * knitr: vignette을 만듭니다
## * pkgdown: 보기 좋은 문서 웹사이트를 만듭니다
## * RefManageR: 패키지 vignette에서 다른 패키지를 인용합니다
## * rmarkdown: README.md를 만들고 vignette을 처리합니다
## * rstudioapi: RStudio에서 파일 사이를 이동합니다
## * sessioninfo: 여러분과 사용자에게 유용한 R 세션의 자세한 정보를 제공합니다
## * usethis: R 패키지 작업을 빠르게 시작할 수 있는 템플릿을 만듭니다


## 패키지 이름에는 몇 가지 규칙이 있습니다. 다음 코드도 사용할 수 있습니다.
available::available("{{Package}}")
## 패키지 이름이 이미 사용 중인지, 그리고 여러분이 모르는 의미가 있는지
## 확인할 수 있습니다.

usethis::create_package("{{Package}}")
## 이 코드는 RStudio에서 새 창을 엽니다

## 참고: 패키지를 자주 만든다면 usethis::use_description()의 도움말을 확인하여
## R에서 작성자 정보의 기본값을 설정하는 방법을 알아보세요.

## biocthis의 패키지 개발용 파일을 추가합니다. 이 스크립트들은 영어(en) 등
## 다른 언어로도 제공되며, 아래 코드로 만들 수 있습니다.
## 모든 언어는 ?biocthis::use_bioc_pkg_templates에서 확인하세요.
# biocthis::use_bioc_pkg_templates(lang = "en")
biocthis::use_bioc_pkg_templates({{{lang_arg}}})

## 다음 단계로 이동: 패키지의 Git과 GitHub 설정하기
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## 이 템플릿은 https://lcolladotor.github.io/biocthis/ 를 사용해 만들었습니다
