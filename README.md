# Практическая работа 1 — маршрутизация, формы и URL как состояние

Flutter Web приложение: калькулятор и конвертер валют.

## Запуск

```bash
flutter pub get
flutter run -d chrome --web-port=5555
```

## Проверки

```bash
flutter analyze
flutter test
flutter build web
```

## Маршруты

| Адрес | Экран |
|-------|--------|
| `/` | Главная |
| `/calculator` | Форма калькулятора |
| `/calculator/result?a=…&op=…&b=…` | Результат вычисления |
| `/converter` | Форма конвертера |
| `/converter/result?amount=…&from=…&to=…` | Результат конвертации |
| любой другой | 404 (`errorBuilder`) |

Параметры уходят в адрес через `context.go(...)` после валидации формы.
Экран результата читает только `state.uri.queryParameters` — прямой переход по ссылке работает.

## Критерии «5»

- Адаптивная раскладка (формы с `maxWidth`)
- Светлая / тёмная тема с сохранением в `SharedPreferences`
- Конвертер запоминает пару валют
- Логика в `lib/logic/`, покрыта `flutter test`
- Округление результата без артефактов double
