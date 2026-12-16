# Swift — JSON → XML

## Задача
Разобрать JSON средствами Foundation и рекурсивно построить XML. Фиксированные теги object/entry/array/item/string/number/boolean/null сохраняют структуру и типы, произвольные ключи помещаются в атрибут key. XML-символы экранируются; недопустимые символы XML 1.0 отклоняются.

## Локальный запуск
Из этой папки (команды для терминала с установленным языком):

```sh
swiftc main.swift -o main
./main input.json output.xml
```

## Docker
```sh
docker build -t nl-swift .
docker run --name nl-swift-demo nl-swift
docker cp nl-swift-demo:/app/output.xml .
docker rm nl-swift-demo
```

## Ожидаемый результат
XML содержит массив sensors, boolean true, число 12.5, null и строку A &amp; B.
