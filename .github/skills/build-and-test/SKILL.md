---
name: build-and-test
description: Створює CMake-конфігурацію збірки, тест BasicAddition на GoogleTest і запускає збірку та тести через CTest.
---

# Skill: build-and-test

## Коли застосовувати
Після `project-scaffold`, коли потрібно додати або перевірити систему збірки та тести.

## Вхідні дані
- Наявні файли `src/hello.hpp`, `src/hello.cpp`, `src/main.cpp`.

## Підкроки
1. **Конфігурація збірки** — `CMakeLists.txt`: бібліотека `hello_lib`, виконуваний файл `hello`,
   GoogleTest через `FetchContent`, `enable_testing()`, `gtest_discover_tests`.
2. **Тестова функція** — `add(int a, int b)` у `src/hello.cpp`.
3. **Unit-тест** — `tests/test_hello.cpp` з тестом `HelloTest.BasicAddition` (і перевіркою `greeting()`).
4. **Запуск**:
   ```
   cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
   cmake --build build --config Release
   ctest --test-dir build -C Release --output-on-failure
   ```

## Створює
`CMakeLists.txt`, `tests/test_hello.cpp`; каталог `build/` (не комітиться).

## Перевірка результату
- Збірка без помилок; `hello` виводить `Hello, World!`.
- CTest: `100% tests passed`.

## Приклад
Вхід: проєкт після scaffold. Очікувано: `[  PASSED  ] 2 tests.`

## Типова помилка
`CMake not found` або немає доступу до мережі для завантаження GoogleTest → зупинитися,
повідомити користувача, не обходити тести.
