# Contributing & Experimenting With Blood

Welcome! **Nucleus** is designed to be both an everyday Sovereign Personal AI Kernel and a clean, readable playground for developers experimenting with the **[Blood programming language](https://github.com/anomalyco/blood)** (`v0.0.23`).

## Quick Developer Loop

1. **Install Blood (`v0.0.23`)**:
   ```sh
   curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh && sh install.sh
   export PATH="$HOME/.blood/bin:$PATH"
   ```
2. **Fetch locked first-party Blood packages & run all tests**:
   ```sh
   blood pkg fetch
   blood test
   ```
3. **Run compile-time capability verification, linter, binary & macOS `.app` build**:
   ```sh
   blood check --all-errors
   blood lint
   blood build nucleus.main -o ./nucleus
   sh scripts/build_macos_app.sh
   ```

## 3 Fun Starter Experiments in This Repo

1. **Test Blood's Compile-Time Capability Firewall Yourself**
   Open [`pkg/nucleus_core/package.blood`](pkg/nucleus_core/package.blood) (notice `caps: [.Clock, .Fs, .Stdio]`). Try calling any network (`std.sys.Net`) or subprocess (`std.sys.Process`) function inside `pkg/nucleus_core/`, then run `blood check`—watch the Blood compiler reject the build before a single binary byte is emitted!
2. **Add a New MCP Tool in 15 Lines (Zero Network / Sans-I/O Tested)**
   Open [`pkg/nucleus_core/mcp_hub.blood`](pkg/nucleus_core/mcp_hub.blood) and add a tool such as `nucleus_list_boundaries` or `nucleus_expiring_note`, then test it completely in memory (with `sql.sqlite.Memory` and `std.sys.MemFs`) inside [`pkg/nucleus_core/kernel_tests.blood`](pkg/nucleus_core/kernel_tests.blood).
3. **Extend the Native GPU Desktop App (`ui.Scene` Headless Tested!)**
   Open [`app/desktop_gui.blood`](app/desktop_gui.blood) to add a new visual widget, filter chip, or inspector card with `ui.kit`, and test it headlessly with zero GPU/display required inside [`app/desktop_gui_tests.blood`](app/desktop_gui_tests.blood) using `ui.Scene` and `ui.FakeShell`.

## Style Checklist Before Opening a PR

- Run `blood test`, `blood check --all-errors`, and `blood lint` with zero warnings.
- Keep `.Net` and `.Process` **out** of `package.blood` and `workspace.blood`—Nucleus's core security promise is compile-time air-gapped execution.
