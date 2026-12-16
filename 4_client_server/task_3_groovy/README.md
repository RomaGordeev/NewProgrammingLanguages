# Groovy — Удалённое хранение заметок

## Задача
Сервер принимает PUT id текст, GET id и LIST. Заметки хранятся в Map и сохраняются в TSV после изменения. При перезапуске с тем же файлом данные восстанавливаются.

## Локальный запуск
Из этой папки (команды для терминала с установленным языком):

```sh
# Терминал 1: groovy main.groovy server
# Терминал 2: groovy main.groovy client PUT lab read chapter
# groovy main.groovy client GET lab
```

## Docker
```sh
docker build -t nl-groovy .
docker run -d --name nl-groovy-server nl-groovy
docker logs nl-groovy-server
# Повтори docker logs, пока не появится строка Listening/listening.
docker exec nl-groovy-server sh -c "groovy main.groovy client PUT lab read chapter && groovy main.groovy client GET lab && groovy main.groovy client LIST"
docker rm -f nl-groovy-server
```

## Ожидаемый результат
PUT → OK; GET → OK read chapter; LIST → OK lab.
