## 이전 단계를 건너뛰었나요? R 패키지의 핵심 파일을 설정하는
## 단계입니다.
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## ********************************************
## commit 전에 패키지 코드 업데이트하기
## ********************************************

## 이 스크립트의 각 단계에 대한 자세한 설명은 다음을 참고하세요.
## https://lcolladotor.github.io/biocthis/articles/ko/biocthis_dev_scripts_ko.html#update

## 패키지의 코드를 Bioconductor에 맞는 형식으로 자동으로 다시 정리합니다
## 이 함수는 RStudio의 마법 지팡이 드롭다운 메뉴에 있는
## "Reformat code" 버튼과 함께 사용할 수 있습니다. 키보드 단축키는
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

## 문서 파일을 다시 만듭니다
devtools::document()

## README.Rmd 파일을 다시 렌더링하여 README.md를 업데이트해야 할 수도
## 있습니다.
devtools::build_readme()

## Bioconductor의 새 릴리스가 나온 후에는(보통 4월과 10월) 업데이트해야 할
## 것이 있는지(보통은 없습니다) 다음 페이지에서 확인하세요.
## https://lcolladotor.github.io/biocthis/articles/ko/biocthis_ko.html#after-a-new-bioconductor-release

## 이 템플릿은 https://lcolladotor.github.io/biocthis/ 를 사용해 만들었습니다
