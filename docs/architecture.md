# Архітектура AI-агента

## Яку проблему вирішує агент
Автоматизує рутинне створення кросплатформного C++ проєкту: структуру каталогів, код,
систему збірки, тести та CI. Замість одного запиту «зроби проєкт» робота розбита на
перевірювані кроки з чіткими входами, виходами та критеріями завершення.

## Компоненти
| Компонент | Файл | Роль |
|---|---|---|
| Agent manifest | `.github/agents/build-engineer.agent.md` | Роль, межі, правила, заборони, критерії успіху |
| Skill `project-scaffold` | `.github/skills/project-scaffold/SKILL.md` | Створення Hello World, README, .gitignore |
| Skill `build-and-test` | `.github/skills/build-and-test/SKILL.md` | CMake, тест BasicAddition, запуск CTest |
| Skill `github-actions` | `.github/skills/github-actions/SKILL.md` | Workflow з matrix для 3 ОС |
| Commands | `.github/prompts/*.prompt.md` | Явні операції, які запускає користувач |

> GitHub Copilot у VS Code читає агентів з `.github/agents/`, команди (prompt files) з
> `.github/prompts/` і skills з `.github/skills/` — тому структура відповідає рекомендованій.

## Commands для користувача
`/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check`, `/init`.


> Примітка: у VS Code є вбудована команда `/init` (генерує `copilot-instructions.md`), тому оркестратор
> з файлу `init.prompt.md` має ім'я **`/lab-init`**, щоб не було конфлікту імен.

## Потік даних між етапами
```
/init
 ├─ /git-init        → репозиторій + .gitignore          → стан Git
 ├─ /create-project  → src/, README.md                    → список файлів
 ├─ /create-build    → CMakeLists.txt, tests/, ci.sh/.bat → результат збірки
 ├─ /create-actions  → .github/workflows/ci.yml           → валідний YAML
 └─ /check           → таблиця OK/FAIL (нічого не змінює)
```

## Обробка помилок оркестратором
- Перед кожним кроком перевіряються передумови.
- Якщо крок завершився помилкою, `init` зупиняється і повідомляє, на якому кроці та чому.
- Помилки не приховуються, а робота не вважається успішною без проходження `/check`.
- Повторний запуск ідемпотентний: наявні правильні файли не перезаписуються.
