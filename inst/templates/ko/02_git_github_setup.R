## 이전 단계를 건너뛰었나요? 패키지를 만드는 단계입니다
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## ********************
## Git과 GitHub 설정하기
## ********************

## 이 스크립트의 각 단계에 대한 자세한 설명은 다음을 참고하세요.
## https://lcolladotor.github.io/biocthis/articles/ko/biocthis_dev_scripts_ko.html#git-github-setup

## Bioconductor는 *.Rproj 파일을 허용하지 않으므로
## 가장 먼저 이 파일을 무시하도록 설정해야 합니다
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## commit을 만드는 옵션을 선택한 다음, RStudio를 다시 시작하는 옵션을 선택하세요
## git이 설치되어 있지 않다면 https://happygitwithr.com/ 의
## "Happy Git and GitHub for the useR"를 읽어 보면 큰 도움이 됩니다.

## 다시 시작한 후에는 Git의 기본 branch 이름을 "devel"로 바꿔야 합니다.
## 이것이 Bioconductor의 새로운 표준이기 때문입니다. 이 단계를 건너뛸 수도
## 있지만, 그러면 나중에 더 복잡한 명령어를 다뤄야 합니다.
## 따라서 Git의 "devel" branch를 사용할 것을 강력히 권장합니다!
usethis::git_default_branch_rename(to = "devel")

## 다음으로 로컬 git 저장소를 GitHub에 연결합니다.
## `organisation`과 `private` 인수를 사용하는 것이 좋을 수도 있습니다
args(usethis::use_github)

## use_github()를 처음 실행한다면 다음도 실행해야 할 수 있습니다.
usethis::gh_token_help()
## 위 명령어는 다음 페이지를 읽어 보라고 안내합니다.
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## 이 페이지에는 R과 GitHub의 연결 설정에 대한 usethis 작성자들의
## 최신 권장 사항이 담겨 있습니다.
usethis::create_github_token()
gitcreds::gitcreds_set()
## 비밀번호가 아니라 GitHub token을 입력하세요! 그렇지 않으면 다음 문제가
## 생길 수 있습니다: https://github.com/r-lib/usethis/issues/1347

## 상황에 따라 gitcreds::gitcreds_set()이 작동하지 않을 수 있습니다. 예를 들어
## https://github.com/r-lib/gitcreds/issues/29 에서 논의된 것처럼
## gitcreds::gitcreds_set()은 Linux를 지원하지 않습니다. 이런 경우에는
## 예전 방식대로 .Renviron 파일을 다음과 같은 내용으로 편집해야 합니다
## (마지막의 빈 줄에 주의하세요!).
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## 그런 다음 R 세션을 다시 시작하세요.
rstudioapi::restartSession()
## 이제는 .Renviron 파일을 편집하는 것을 강력히 권장하지 않습니다.
## gitcreds가 제공하는 더 안전한 방식과 달리, GitHub 개인 액세스 토큰(PAT)을
## 일반 텍스트로 저장하기 때문입니다.

## 이제 use_github()를 실행하세요
usethis::use_github()
## 표시되는 안내를 따르세요. 예를 들어 터미널에서 다음을 실행합니다.
## git push --set-upstream origin devel

## 다음 단계로 이동: 패키지의 핵심 파일 설정하기
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## 이 템플릿은 https://lcolladotor.github.io/biocthis/ 를 사용해 만들었습니다
