# Learning (Flutter)

Мини‑приложение для обучения школьным предметам: **энциклопедия тем** + **задачи по темам** + **настройки темы**.

## Основные экраны

- **Старт**: “Задачи”, “Энциклопедия”, “Настройки”, “Выйти”.
- **Энциклопедия**: grid предметов → список тем → экран темы (описание + **источники ссылками**).
- **Задачи**: предметы → темы → список задач по теме (с раскрытием ответа/решения).
- **Настройки**: тема приложения (system/light/dark).

## Данные и принцип работы

- **Локальная БД**: ObjectBox.
  - **DTO** (модели БД) лежат в `features/**/data/dto/`.
  - **Entity** (модели UI) лежат в `features/**/domain/entities/`.
  - Репозитории читают/пишут DTO и маппят в Entity.
- **Сидинг**: при первом запуске заполняется база базовыми предметами/темами/задачами.
  - Логика: `lib/features/seed/seed_service.dart`
- **Навигация**: `auto_route` (router + observer).
- **DI**: `get_it` (контейнер: `lib/core/di/get_it_container.dart`).
- **Настройки**: `shared_preferences`.
- **Логирование**: `AppLogger`, плюс логирование навигации через observer.
- **UI**: избегаем `setState`, локальные состояния — через `ValueNotifier`/`ValueListenableBuilder`.

## Запуск

```bash
flutter pub get
flutter run
```

## Генерации (ObjectBox/AutoRoute)

```bash
dart run build_runner build --delete-conflicting-outputs
```

