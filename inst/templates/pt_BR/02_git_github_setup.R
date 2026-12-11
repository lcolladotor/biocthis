## Você pulou o passo anterior? Aquele de criar o seu pacote
rstudioapi::navigateToFile(usethis::proj_path("dev", "01_create_pkg.R"))

## **************************
## Configure o Git e o GitHub
## **************************

## Para uma explicação detalhada de cada passo deste script (em inglês), consulte
## https://lcolladotor.github.io/biocthis/articles/biocthis_dev_scripts.html#git-github-setup

## O Bioconductor não permite arquivos *.Rproj,
## então precisamos ignorá-los antes de qualquer outra coisa
usethis::use_git_ignore("*.Rproj")
usethis::use_git() ## Escolha a opção de fazer o commit e depois a de reiniciar o RStudio
## Se você não tem o git instalado, provavelmente vai ser muito útil ler
## "Happy Git and GitHub for the useR" em https://happygitwithr.com/.

## Depois de reiniciar, precisamos mudar o nome do branch principal do Git para
## "devel", já que este é o novo padrão no Bioconductor. Você pode pular este
## passo, mas mais adiante vai ter que usar comandos mais complicados.
## Por isso, recomendamos muito que você use o branch "devel" do Git!
usethis::git_default_branch_rename(to = "devel")

## Agora conectamos o seu repositório local de git ao GitHub. Talvez você
## queira usar os argumentos `organisation` e `private`
args(usethis::use_github)

## Se for a primeira vez que você roda use_github(), talvez também precise rodar:
usethis::gh_token_help()
## O comando acima vai sugerir que você leia mais em
## https://usethis.r-lib.org/articles/articles/git-credentials.html
## que contém as recomendações mais recentes dos autores do usethis para
## configurar a conexão entre o R e o GitHub.
usethis::create_github_token()
gitcreds::gitcreds_set()
## Digite o seu token do GitHub, não a sua senha! Caso contrário, você pode
## ter este problema: https://github.com/r-lib/usethis/issues/1347

## Em algumas situações, gitcreds::gitcreds_set() pode não funcionar. Por
## exemplo, gitcreds::gitcreds_set() não funciona no Linux, como discutido em
## https://github.com/r-lib/gitcreds/issues/29. Nessas situações, você precisa
## usar o método antigo de editar o seu arquivo .Renviron com um conteúdo como
## o seguinte (repare na linha vazia no final!):
# GITHUB_PAT=YOUR_40_CHARACTERS_TOKEN
#
usethis::edit_r_environ()
## Depois reinicie a sua sessão de R.
rstudioapi::restartSession()
## Editar o arquivo .Renviron não é mais recomendado, já que ele guarda o seu
## token de acesso pessoal (PAT) do GitHub como texto simples, em vez de usar o
## método mais seguro oferecido pelo gitcreds.

## Agora rode use_github()
usethis::use_github()
## Siga as instruções que aparecerem, como rodar no terminal:
## git push --set-upstream origin devel

## Passe para o próximo passo: configurar os arquivos principais do seu pacote
rstudioapi::navigateToFile(usethis::proj_path("dev", "03_core_files.R"))

## Este modelo foi criado com https://lcolladotor.github.io/biocthis/
