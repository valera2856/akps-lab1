---
agent: build-engineer
description: Перевіряє Git-репозиторій, створює або оновлює .gitignore, показує стан Git.
---
Виконай команду **git-init**:
1. Перевір, чи поточний каталог є Git-репозиторієм (`git rev-parse --is-inside-work-tree`). Якщо ні — виконай `git init -b master`.
2. Переконайся, що `.gitignore` існує і містить `build/`, `out/`, `cmake-build-*/`, `.vs/`, `.vscode/`, `.DS_Store`. Додай лише відсутні рядки.
3. Покажи `git status --short` і поточну гілку.
Не роби commit, push чи видалення файлів. Наприкінці коротко звітуй.
