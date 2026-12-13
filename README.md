# Лабораторна робота №1 — AI-агент для автоматизації розробки та CI/CD

**Студент:** Лабойко Валерій Валерійович
**Група:** КІ-401
**Дисципліна:** Автоматизоване проєктування комп'ютерних систем
**Варіант:** 1 — C++ / CMake / GoogleTest (CTest)

## Опис
Мінімальний кросплатформний C++ проєкт `hello`, створений і підтримуваний AI-агентом
`build-engineer` (GitHub Copilot, VS Code). Агент має три skills, шість commands та оркестратор
`init`; CI у GitHub Actions збирає і тестує проєкт на Windows, Linux і macOS.

## Структура
```
.github/agents/build-engineer.agent.md   — manifest агента
.github/prompts/*.prompt.md              — commands (git-init, create-project, create-build,
                                           create-actions, check, init)
.github/skills/*/SKILL.md                — skills (project-scaffold, build-and-test, github-actions)
.github/workflows/ci.yml                 — CI для Windows, Linux, macOS
src/                                     — вихідний код
tests/                                   — unit-тести GoogleTest
docs/                                    — архітектура та інструкція
ci.sh / ci.bat                           — скрипти збірки та тестування
```

## Запуск агента
1. Відкрити репозиторій у VS Code з розширенням GitHub Copilot (студентський план).
2. Відкрити Copilot Chat, обрати режим **Agent** і агента **build-engineer**.
3. Ввести `/lab-init` (оркестратор; `/init` у VS Code — вбудована команда) — агент послідовно виконає всі кроки.

## Локальна збірка
Потрібні CMake ≥ 3.16 і компілятор C++17.
```bash
./ci.sh          # Linux / macOS
ci.bat           # Windows
```
Очікуваний вивід: `100% tests passed` і `Hello, World!`.
