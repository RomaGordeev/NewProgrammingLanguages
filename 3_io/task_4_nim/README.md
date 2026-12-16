# Nim — Хранение и поиск контактов

## Задача
Загрузить TSV с именами и телефонами, добавлять контакты и искать по фрагменту имени без учёта регистра ASCII. Телефон хранится строкой; добавление сохраняет файл.

## Локальный запуск
Из этой папки (команды для терминала с установленным языком):

```sh
nim c -d:release -o:main main.nim
./main contacts.tsv < commands.txt
# Интерактивно: ./main contacts.tsv
```

## Docker
```sh
docker build -t nl-nim .
docker run --name nl-nim-demo nl-nim
docker cp nl-nim-demo:/app/contacts.tsv .
docker rm nl-nim-demo
```

## Ожидаемый результат
Поиск ann выводит Anna: +100 и Ann Lee: +300.
