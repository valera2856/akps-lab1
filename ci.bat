@echo off
REM Build and tests for Windows
cmake -S . -B build || exit /b 1
cmake --build build --config Release || exit /b 1
ctest --test-dir build -C Release --output-on-failure || exit /b 1
build\Release\hello.exe || exit /b 1
