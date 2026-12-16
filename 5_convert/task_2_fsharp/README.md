# F# — CSV → JSON

## Задача
Преобразовать CSV с заголовками в JSON-массив объектов. CSV разбирается самостоятельно, JSON создаёт стандартная библиотека .NET System.Text.Json. Значения сохраняются строками (без угадывания типа); заголовки должны быть уникальными и непустыми. Многострочные поля не поддерживаются.

## Локальный запуск
Из этой папки (команды для терминала с установленным языком):

```sh
dotnet fsi main.fsx input.csv output.json
```

## Docker
```sh
docker build -t nl-fsharp .
docker run --name nl-fsharp-demo nl-fsharp
docker cp nl-fsharp-demo:/app/output.json .
docker rm nl-fsharp-demo
```

## Ожидаемый результат
2 объекта; у первого item=Notebook, quantity="3", comment="blue, A4".
