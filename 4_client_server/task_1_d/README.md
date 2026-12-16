# D — TCP-калькулятор

## Задача
TCP-сервер принимает одну строку OP A B, проверяет параметры и отправляет OK или ERR. Клиент подключается на 127.0.0.1:9101. Чтение ограничено 4096 байтами, send учитывает частичную отправку.

## Локальный запуск
Из этой папки (команды для терминала с установленным языком):

```sh
ldc2 main.d -of=main
# Терминал 1: ./main server
# Терминал 2: ./main client ADD 7 5
# ./main client DIV 5 0
```

## Docker
```sh
docker build -t nl-d .
docker run -d --name nl-d-server nl-d
docker logs nl-d-server
# Повтори docker logs, пока не появится строка Listening/listening.
docker exec nl-d-server ./main client ADD 7 5
docker rm -f nl-d-server
```

## Ожидаемый результат
ADD 7 5 → OK 12; DIV 5 0 → ERR division by zero.
