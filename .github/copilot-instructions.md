# Repository instructions

## Project

This is a minimal cross-platform C++17 project named `hello`. CMake builds a library,
an executable, and GoogleTest unit tests; CTest discovers and runs the tests. GitHub
Actions runs the same CI scripts on Ubuntu, Windows, and macOS.

The repository also contains a Copilot build-engineer agent under `.github/agents/`,
skills under `.github/skills/`, and prompt commands under `.github/prompts/`. Preserve
this metadata and the documented orchestration when changing repository automation.

## Build and test

Prerequisites: CMake 3.16 or newer and a C++17 compiler. GoogleTest 1.15.2 is downloaded
through CMake `FetchContent` when tests are configured.

Use the platform script for the normal CI-equivalent build:

- macOS/Linux: `./ci.sh`
- Windows Command Prompt: `ci.bat`

The macOS/Linux script configures `build/` as Release, builds, runs CTest with
`--output-on-failure`, and executes `./build/hello`. The Windows script uses the Release
configuration and executes `build\Release\hello.exe`.

For manual CMake commands:

```bash
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
./build/hello
```

Windows:

```bat
cmake -S . -B build
cmake --build build --config Release
ctest --test-dir build -C Release --output-on-failure
build\Release\hello.exe
```

Run one test by its discovered CTest name:

```bash
ctest --test-dir build -C Release --output-on-failure -R '^HelloTest.BasicAddition$'
```

CTest discovery is configured through `gtest_discover_tests(hello_tests)`, so test names
follow the GoogleTest suite/test names. The other test name is
`HelloTest.Greeting`.

No dedicated lint or formatting command is configured.

## Architecture

- `src/hello.hpp` / `src/hello.cpp`: implementation of the `hello` namespace API,
  currently `greeting()` and `add()`.
- `src/main.cpp`: executable entry point; prints `hello::greeting()`.
- `tests/test_hello.cpp`: GoogleTest cases for `BasicAddition` and `Greeting`.
- `CMakeLists.txt`: defines exactly `hello_lib`, `hello`, and, when `BUILD_TESTING` is
  enabled, `hello_tests`.
- `ci.sh` / `ci.bat`: the cross-platform local CI entry points.
- `.github/workflows/ci.yml`: matrix CI for `ubuntu-latest`, `windows-latest`, and
  `macos-latest`.
- `docs/architecture.md` / `docs/usage.md`: repository-specific architecture and usage
  documentation.

The library is linked into the executable and test target. Add public API declarations
to `src/hello.hpp` and implementations to `src/hello.cpp`; keep `main.cpp` focused on
the executable entry point.

## Repository conventions

- Keep C++ language level at C++17.
- Keep new public functions in the `hello` namespace and include `hello.hpp` as the
  declared API.
- Keep unit tests in `tests/test_hello.cpp` or add test source files to the existing
  `hello_tests` target.
- Preserve `hello_lib`, `hello`, and `hello_tests` as the only CMake targets unless a
  change explicitly requires otherwise.
- `gtest_discover_tests` is the test discovery mechanism; do not add a separate test
  runner unless CMake test discovery is replaced.
- `build/` and the other generated directories/artifacts are ignored; do not track build
  outputs or add secret values to source or workflow files.
- CI must continue to use `ci.sh` on Linux/macOS and `ci.bat` on Windows. Preserve the
  three-runner matrix and upload behavior for `hello` binaries.
- Make changes small and idempotent. Do not overwrite correct existing files; for agent
  or automation changes, update the manifest, skill, prompt, and documentation together
  when their behavior changes.
- The Copilot `/init` command runs `/git-init`, `/create-project`, `/create-build`,
  `/create-actions`, and `/check` in order. A failing step stops the remaining workflow.
