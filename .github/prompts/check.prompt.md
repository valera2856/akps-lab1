---
agent: build-engineer
description: Перевіряє структуру, конфігурацію, збірку, тести та YAML workflow. Нічого не змінює.
---
Виконай команду **check**. **Нічого не змінюй** — лише перевір і звітуй:
1. Структура: `src/`, `tests/`, `docs/`, `CMakeLists.txt`, `README.md`, `.gitignore`, агент, 3 skills, 6 commands.
2. `.gitignore` містить `build/`; `git ls-files build` порожній.
3. Збірка: `./ci.sh` (або `ci.bat` на Windows) завершується з кодом 0.
4. `hello` виводить `Hello, World!`; тест `BasicAddition` проходить.
5. `ci.yml` містить ubuntu-latest, windows-latest, macos-latest.
Виведи таблицю: перевірка | результат (OK / FAIL) | коментар.
