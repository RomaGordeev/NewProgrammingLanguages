# Clojure — Сервер ключ–значение

## Задача
Мини-хранилище с SET, GET, DEL, SIZE. Каждый запрос обрабатывается future; atom хранит неизменяемую карту, swap! и swap-vals! атомарно обновляют состояние. Хранилище непостоянное и предназначено для локального учебного запуска.

## Локальный запуск
Из этой папки (команды для терминала с установленным языком):

```sh
# Терминал 1: clojure main.clj server
# Терминал 2: clojure main.clj client SET color blue
# clojure main.clj client GET color
```

## Docker
```sh
docker build -t nl-clojure .
docker run -d --name nl-clojure-server nl-clojure
docker logs nl-clojure-server
# Повтори docker logs, пока не появится строка Listening/listening.
docker exec nl-clojure-server sh -c "clojure main.clj client SET color blue && clojure main.clj client GET color && clojure main.clj client SIZE && clojure main.clj client DEL color"
docker rm -f nl-clojure-server
```

## Ожидаемый результат
SET → OK; GET → OK blue; SIZE → OK 1; DEL → OK.
