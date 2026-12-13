---
name: github-actions
description: Створює .github/workflows/ci.yml з matrix для Windows, Linux і macOS, що збирає проєкт і запускає тести.
---

# Skill: github-actions

## Коли застосовувати
Коли проєкт локально збирається і тести проходять, а CI ще не налаштовано.

## Вхідні дані
- Робочий `CMakeLists.txt` з тестами.
- Гілки для запуску: `develop`, `master`.

## Що створює
`.github/workflows/ci.yml`:
- тригери `push` і `pull_request` у `develop` та `master`;
- одна job `build-and-test` з `strategy.matrix.os: [ubuntu-latest, windows-latest, macos-latest]`;
- кроки: checkout → configure (cmake) → build → test (ctest) → завантаження артефакту `hello`.
Workflow викликає лише скрипти `ci.sh` (Linux/macOS) або `ci.bat` (Windows), які самі збирають
проєкт і запускають тести.

## Перевірка результату
- YAML валідний, matrix містить три ОС.
- У файлі немає секретів і токенів.
- Після push у `develop` усі три job зелені.

## Приклад
Вхід: push у `develop`. Очікувано: 3 успішні job, артефакти `hello-ubuntu-latest`, `hello-windows-latest`, `hello-macos-latest`.

## Типова помилка
На Windows бінарник лежить у `build/Release/hello.exe`, а не `build/hello` → шлях до артефакту
має враховувати ОС.
