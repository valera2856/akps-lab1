---
name: project-scaffold
description: Створює мінімальний C++ Hello World проєкт (src, tests, docs, README, .gitignore). Використовувати, коли репозиторій порожній або в ньому бракує базових файлів.
---

# Skill: project-scaffold

## Коли застосовувати
Коли в репозиторії немає `src/main.cpp`, `README.md` або `.gitignore`, або потрібно
створити проєкт з нуля.

## Вхідні дані
- `language`: C++ (стандарт C++17)
- `project_name`: назва проєкту (за замовчуванням `hello`)

## Що створює
- `src/hello.hpp`, `src/hello.cpp` — функції `greeting()` та `add(int, int)`.
- `src/main.cpp` — точка входу, виводить `Hello, World!`.
- `README.md` — ПІБ, група, варіант, опис і спосіб запуску.
- `.gitignore` — `build/`, `out/`, `cmake-build-*/`, `*.o`, `*.exe`, `.vs/`, `.vscode/`, `.DS_Store`.
- `docs/` — каталог для документації.

## Перевірка результату
1. Усі перелічені файли існують.
2. `.gitignore` містить `build/`.
3. `src/main.cpp` включає `hello.hpp` і викликає `greeting()`.

## Приклад
Вхід: `language=C++`, `project_name=hello`
Очікуваний результат: структура вище; команда запуску — `./build/hello` (Linux/macOS) або `build\Debug\hello.exe` (Windows).

## Типова помилка
Файли вже існують → не перезаписувати, а повідомити, що крок пропущено.
