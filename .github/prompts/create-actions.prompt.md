---
agent: build-engineer
description: Викликає skill github-actions і створює CI workflow для Windows, Linux, macOS.
---
Виконай команду **create-actions**, використовуючи skill `github-actions`.
Створи `.github/workflows/ci.yml` з тригерами push/pull_request у `develop` і `master`,
однією job з matrix `ubuntu-latest`, `windows-latest`, `macos-latest`, що викликає `ci.sh` / `ci.bat`
і завантажує артефакт. Не додавай секретів. Якщо файл існує і коректний — не змінюй його.
