---
agent: build-engineer
description: Викликає skill build-and-test, створює конфігурацію CMake і тести GoogleTest.
---
Виконай команду **create-build**, використовуючи skill `build-and-test`.
1. Створи або перевір `CMakeLists.txt` (hello_lib, hello, hello_tests, GoogleTest через FetchContent).
2. Створи `tests/test_hello.cpp` з тестом `HelloTest.BasicAddition`.
3. Створи скрипти `ci.sh` і `ci.bat`, що конфігурують, збирають і запускають тести.
Не дублюй цілі, якщо вони вже є. Звітуй про результат.
