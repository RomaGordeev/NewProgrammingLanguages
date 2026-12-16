# Perl — Анализатор текстовых логов

## Задача
Прочитать строки лога по шаблону дата, время, уровень, компонент, сообщение. Регулярное выражение выделяет уровень и компонент; хеши накапливают статистику, неправильные строки учитываются отдельно.

## Локальный запуск
Из этой папки (команды для терминала с установленным языком):

```sh
perl main.pl sample.log
# Без аргумента путь вводится с консоли: perl main.pl
```

## Docker
```sh
docker build -t nl-perl .
docker run --name nl-perl-demo nl-perl
docker cp nl-perl-demo:/app/report.txt .
docker rm nl-perl-demo
```

## Ожидаемый результат
INFO: 2; WARN: 1; ERROR: 2; INVALID: 1; ERROR db: 2.
