## 이전 단계를 건너뛰었나요? Git과 GitHub를 설정하는 단계입니다
rstudioapi::navigateToFile(usethis::proj_path("dev", "02_git_github_setup.R"))

## ***********************************************************
## Bioconductor에 맞는 패키지의 핵심 파일 설정하기
## ***********************************************************

## 이 스크립트의 각 단계에 대한 자세한 설명은 다음을 참고하세요.
## https://lcolladotor.github.io/biocthis/articles/ko/biocthis_dev_scripts_ko.html#core-files

## 패키지의 DESCRIPTION 파일을 편집합니다
## 자세한 내용은 https://r-pkgs.org/description.html 과
## http://contributions.bioconductor.org/description.html 을 참고하세요

## 예시는 https://github.com/lcolladotor/biocthis/blob/devel/DESCRIPTION
## 을 참고하세요.

## 최소한 버전을 0.99.0(또는 그 이하)으로 바꿔야 합니다.
## 이것이 Bioconductor에서 사용해야 하는 버전 번호이기 때문입니다.

## biocViews 필드도 추가해야 합니다. 예를 들면 다음과 같습니다.
## biocViews: Software

## 많은 Bioconductor 패키지가 다음 라이선스를 사용합니다.
## license: Artistic-2.0

## Date 필드도 추가하는 것이 좋습니다. 이 필드는 패키지의 인용 정보를 만들 때
## 사용됩니다. YYYY-MM-DD 형식을 사용하세요. 예를 들면 다음과 같습니다.
## Date: 2020-04-29

## 이 함수가 이러한 기본값을 모두 설정해 줍니다
biocthis::use_bioc_description()
## 하지만 일부는 여전히 직접 편집해야 합니다
rstudioapi::navigateToFile(usethis::proj_path("DESCRIPTION"))

## README.Rmd 파일을 만듭니다
biocthis::use_bioc_readme_rmd()
devtools::build_readme()

## 필요에 따라 편집하세요. devtools::build() 또는 RStudio의
## 키보드 단축키로 패키지를 설치할 수도 있습니다.
## macOS: command + shift + B
## Windows: control + shift + B

## README.Rmd 파일의 `knit` 버튼을 클릭하여 README.md 파일을
## 만드세요.

## NEWS.md 파일을 추가합니다
## Bioconductor의 NEWS 파일에 대한 자세한 내용은
## http://bioconductor.org/developers/package-guidelines/#news 를 참고하세요.
biocthis::use_bioc_news_md()

## 사용자와 기여자를 위한 정보를 추가합니다
biocthis::use_bioc_coc()
usethis::use_tidy_contributing()
biocthis::use_bioc_support()
biocthis::use_bioc_issue_template()
biocthis::use_bioc_feature_request_template()
biocthis::use_bioc_citation()

## README.Rmd 파일에 배지(badges)를 추가합니다
usethis::use_lifecycle_badge("Experimental")
biocthis::use_bioc_badges()
## 참고: Bioconductor 패키지가 실험 데이터, 주석(annotation) 또는 workflow
## 패키지라면 생성된 배지를 편집해야 합니다!
usethis::use_github_actions_badge("check-bioc.yml")
biocthis::use_bioc_runiverse_action()
usethis::use_github_actions_badge("r-universe.yml")

## 테스트를 사용할 수 있게 합니다
usethis::use_testthat()
usethis::use_test("example_test") ## covr를 실행하려면 테스트가 최소 하나 있어야 합니다
usethis::use_coverage()

## README.Rmd 파일을 다시 knit 하여 README.md 파일을 업데이트합니다
devtools::build_readme()

## vignette 템플릿을 추가합니다. Bioconductor 패키지의 문서는 영어로 작성되므로
## 제목은 영어로 되어 있습니다.
pkg <- basename(usethis::proj_get())
biocthis::use_bioc_vignette(pkg, paste("Introduction to", pkg))

## 패키지에 데이터를 포함하려면 먼저 Bioconductor 가이드라인
## https://contributions.bioconductor.org/data.html 을 확인하세요.
## 그런 다음 데이터를 만든 방법을 기록하는 스크립트를 inst/scripts/ 에 만드세요.
## 이 스크립트는 마지막에 DESCRIPTION 파일에서 LazyData: true 를 설정하지 않고
## 데이터를 data/ 에 저장합니다.
# biocthis::use_bioc_data_raw("my_data")

## 패키지를 검사하기 위한, Bioconductor에 맞는 GitHub Actions workflow를
## 추가합니다. 이 스크립트의 나머지 부분에 맞는 pkgdown과 testthat 단계가
## 활성화됩니다.
biocthis::use_bioc_github_action(pkgdown = TRUE, testthat = TRUE)
## https://github.com/{{github_spec_lowercase}}/settings/actions 에 접속하여
## 다음을 활성화해야 합니다.
## > Workflow permissions > Read and write permissions
## 그런 다음 "Save"를 클릭하고 나서 이 스크립트의 안내를 계속 진행하세요.

## biocthis::use_bioc_github_action()에는 이 모든 옵션에 해당하는 인수가 있지만,
## 그 인수를 사용하지 않았고 다음과 같은 경우:
## * 패키지에 testthat 테스트가 없다면: has_testthat = 'false'
## * covr 단계를 실행하고 싶지 않다면: run_covr = 'false'
## * pkgdown을 사용하고 싶지 않다면: run_pkgdown = 'false'
## * docker 이미지를 빌드하고 싶지 않다면: run_docker = 'false'
## * 일부 운영체제에서만 테스트하고 싶다면 check_os를 편집하세요. 예를 들면:
##   check_os = 'linux' (기본값은 'linux, macOS, windows')
rstudioapi::navigateToFile(usethis::proj_path(".github", "workflows", "check-bioc.yml"))

## git의 전역 설정을 구성합니다
usethis::edit_git_config()
## GitHub 계정과 일치하는 정보를 사용하세요
## 내용 예시(들여쓰기는 공백 4칸):
# [user]
#     name = Your Full Name
#     email = your.email@somewhere.com
#

## pkgdown의 css 파일을 설정합니다
biocthis::use_bioc_pkgdown_css()

## 문서 웹사이트를 빌드하기 전에 패키지를 로컬에 설치합니다
devtools::install()

## ************************* 경고 시작 *********************************
## 경고: 다음 함수를 실행하기 전에 git commit 하세요!
## 그렇지 않으면 작업 내용을 잃을 수 있습니다!!!
## ************************* 경고 끝 ***********************************
##
## GitHub Actions의 자동 업데이트가 작동하도록, 적어도 한 번은 로컬에서
## pkgdown으로 배포하세요. 이렇게 하면 GitHub 저장소에 gh-pages branch가
## 만들어지며, pkgdown이 이를 인식하고 나중에 사용할 수 있게 됩니다.
pkgdown::deploy_to_branch() ## 실행하기 전에 위의 경고를 확인하세요!

## 패키지 개발에 대한 자세한 내용은 다음을 참고하세요.
## * http://contributions.bioconductor.org/
## * https://r-pkgs.org/

## 다음 단계로 이동: "git commit" 전에 패키지 코드 업데이트하기
rstudioapi::navigateToFile(usethis::proj_path("dev", "04_update.R"))

## 이 템플릿은 https://lcolladotor.github.io/biocthis/ 를 사용해 만들었습니다
