# Scala — Клиент-серверный чат

## Задача
Чат с историей: SEND имя: сообщение добавляет запись, HISTORY получает последние 20 сообщений. Это простой pull-чат: клиент запрашивает историю, сервер не рассылает сообщения автоматически. Сервер обрабатывает запросы последовательно, данные в памяти.

## Локальный запуск
Из этой папки (команды для терминала с установленным языком):

```sh
scalac Main.scala
# Терминал 1: scala -nc Main server
# Терминал 2: scala -nc Main client SEND Alice: hello
# scala -nc Main client HISTORY
```

## Docker
```sh
docker build -t nl-scala .
docker run -d --name nl-scala-server nl-scala
docker logs nl-scala-server
# Повтори docker logs, пока не появится строка Listening/listening.
docker exec nl-scala-server sh -c "scala -nc Main client SEND Alice: hello && scala -nc Main client SEND Bob: hi && scala -nc Main client HISTORY"
docker rm -f nl-scala-server
```

## Ожидаемый результат
Два SEND → OK; HISTORY → Alice: hello | Bob: hi.
