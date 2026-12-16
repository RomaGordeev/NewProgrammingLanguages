# Common Lisp — INI → S-выражения

## Задача
Разобрать INI-файл в список секций и пар ключ–значение. Строки и комментарии обрабатываются вручную, write создаёт корректные читаемые S-выражения без eval/read входных данных. При повторном ключе побеждает последнее значение; значения остаются строками. Поддерживаются комментарии только на отдельных строках, без интерполяции и многострочных значений.

## Локальный запуск
Из этой папки (команды для терминала с установленным языком):

```sh
sbcl --script main.lisp input.ini output.sexp
```

## Docker
```sh
docker build -t nl-lisp .
docker run --name nl-lisp-demo nl-lisp
docker cp nl-lisp-demo:/app/output.sexp .
docker rm nl-lisp-demo
```

## Ожидаемый результат
Секции global, server, logging; port="9090", message="a=b".
