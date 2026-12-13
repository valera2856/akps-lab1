# Інструкція з використання

## 1. Підготовка
- VS Code + розширення **GitHub Copilot** і **GitHub Copilot Chat** (вхід акаунтом зі студентським планом).
- CMake ≥ 3.16, компілятор C++17 (macOS: `xcode-select --install`, `brew install cmake`).

## 2. Створення репозиторію і гілок
```bash
git init -b master
git add . && git commit -m "Initial agent setup"
git checkout -b develop
git checkout -b feature/hello-agent
git remote add origin https://github.com/valera2856/akps-lab1.git
git push -u origin master develop feature/hello-agent
```

## 3. Запуск агента
У Copilot Chat → режим **Agent** → агент **build-engineer** → команда:
```
/lab-init
```
Окремі кроки: `/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check`.

## 4. Локальна перевірка
```bash
./ci.sh
```
Очікувано: `[  PASSED  ] 2 tests`, `100% tests passed`, `Hello, World!`.

## 5. Pull request
Створити PR з `feature/hello-agent` у `develop`, дочекатися зелених job для
ubuntu-latest, windows-latest, macos-latest, змерджити.
