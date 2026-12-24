# КТ1. Terraform и Docker

Конфигурация создаёт локальные контейнеры Nginx и Apache CouchDB. Внешние порты и префикс имён находятся в переменных. Terraform выводит URL Nginx и панели CouchDB.


## Запуск в Windows через WSL 2

В PowerShell выполните `wsl --list --verbose` и откройте свою Ubuntu с `VERSION 2`. Если Ubuntu ещё нет, установите её командой `wsl --install -d Ubuntu-24.04` в PowerShell от администратора. Для всех КТ можно использовать один дистрибутив. [Установка и команды WSL](https://learn.microsoft.com/ru-ru/windows/wsl/install)

Если пользуетесь Docker Desktop, запустите его в режиме Linux-контейнеров. В **Settings → General** включите **Use the WSL 2 based engine**, а в **Settings → Resources → WSL Integration** включите доступ для своей Ubuntu. Уже работающий Docker Engine внутри Ubuntu также подходит. Все команды ниже выполняйте в Bash внутри Ubuntu. [Настройка Docker Desktop для WSL](https://docs.docker.com/desktop/features/wsl/)

Установите утилиты и распакуйте ZIP в домашнюю папку Ubuntu. В примере архив сохранён в папке загрузок Windows. Замените `ИМЯ_ПОЛЬЗОВАТЕЛЯ` на имя папки своего профиля.

```bash
sudo apt update
sudo apt install -y unzip
docker info
mkdir -p "$HOME/cloud-kt"
unzip "/mnt/c/Users/ИМЯ_ПОЛЬЗОВАТЕЛЯ/Downloads/kt1-terraform.zip" -d "$HOME/cloud-kt"
cd "$HOME/cloud-kt/kt1-terraform"
```

Установите [Terraform для Ubuntu](https://developer.hashicorp.com/terraform/install) и проверьте его командой `terraform version`. Затем выполните команды из раздела «Запуск». Адреса Nginx и CouchDB возьмите из вывода Terraform. Их можно открыть в браузере Windows.

## Запуск

Нужны Terraform и работающий Docker Engine. Выполните команды из папки проекта и введите пароль для администратора CouchDB `ct1_admin`.

```bash
read -rsp 'Пароль CouchDB: ' TF_VAR_couchdb_password
printf '\n'
export TF_VAR_couchdb_password
terraform init
terraform apply
terraform output
```

Откройте оба URL из вывода. По первому адресу должна открыться стартовая страница Nginx, по второму — панель CouchDB. Чтобы сменить занятые порты, задайте `TF_VAR_web_port` и `TF_VAR_couchdb_port` перед запуском.

## Завершение

```bash
terraform destroy
unset TF_VAR_couchdb_password
```
