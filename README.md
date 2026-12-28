[![BloodPkg](https://bloodpkg.org/badge/nextscaleai/nucleus.svg)](https://bloodpkg.org/pkg/nextscaleai/nucleus/)

<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/logo-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/logo.png">
  <img alt="Nucleus" src="docs/assets/logo.png" width="380">
</picture>

<br><br>

**The Air-Gapped Personal Human Kernel for the Post-App AI Era — Built in [Blood](https://github.com/anomalyco/blood)**

*Native Metal GPU Desktop App (`Nucleus.app`) · Portable Memory Across Unlimited AIs · Deterministic Non-Git Boundaries & 1-ms Undo · Mathematically Zero Internet (`.Net` Absent at Compile Time)*

</div>

---

## Why Nucleus Exists

As AI accelerates, traditional single-purpose apps—and eventually traditional OS menus—dissolve into AI agents. When AI *becomes* the interface, building another standalone notes app or utility makes no sense.

Instead, **only two things still belong strictly to the human**:

1. **Who I Am (Portable Memory Spine)** — Frontier AI models leapfrog each other every few weeks. Your personal context, preferences, active goals, and rules shouldn't be trapped inside one company's cloud. Nucleus gives **Claude, ChatGPT/Codex, Gemini, Grok/MCP workflows, Cursor, OpenCode, Antigravity, and T3 Code** one instant (`<0.2ms`) local memory spine that *you* inspect, lock, or mute with a click.
2. **What You May Touch (Hard Boundaries & 1-ms Byte Undo)** — You cannot use a probabilistic LLM to guard another LLM, and 99% of everyday human files (`Taxes/`, `Documents/`, contracts, writing) do **not** live inside Git repositories. Nucleus enforces deterministic folder boundaries, takes automatic **BLAKE3 byte-exact pre-write snapshots** before any permitted AI edit, chains every action into a **tamper-evident audit log**, and rolls back any AI mistake in **1 millisecond**.

> [!IMPORTANT]
> **Native Desktop App with Zero Electron, Zero Localhost Server, and Zero `.Net`!**
> Because Nucleus's point-and-click desktop window is rendered directly on the GPU via Blood's native `pkg/ui` (instead of a local web server or browser wrapper), [`pkg/nucleus_core/package.blood`](pkg/nucleus_core/package.blood) and [`app/package.blood`](app/package.blood) keep `caps: [.Clock, .Env, .Fs, .Stdio]` — **`.Net` (internet sockets) and `.Process` (spawning shell commands) remain completely omitted.** The Blood compiler mathematically refuses to compile Nucleus or any dependency if it ever attempts to open a network socket or execute a shell command.

---

## How Nucleus Complements Multi-Agent Harnesses (Like T3 Code)

| Capability | Coding Harnesses (e.g. T3 Code) | **Nucleus (Built in Blood)** |
|---|---|---|
| **Primary Audience** | Developers orchestrating coding CLIs in Git repos | **Every human** (point-and-click `Nucleus.app`, works across non-Git life folders *and* coding tools) |
| **Human Interface** | Web / Electron developer IDE | **Native GPU Desktop Window (`Nucleus.app`) + optional Terminal UI (`nucleus tui`)** |
| **Safety Mechanism** | Git worktrees & GitHub Pull Requests | **Deterministic folder walls + automatic pre-write byte snapshots + 1-ms undo (no Git needed)** |
| **Cross-AI Memory** | Intentionally minimal / external plugins | **Curated, human-locked Memory Spine (`Lock`, `Mute`, fuzzy search, Turn-1 briefing)** |
| **Network Isolation** | Networked local/remote web server | **Compile-time air-gapped by Blood (`NO .Net`, `NO .Process`)** |
| **Works Together?** | Host (`Settings -> Tools -> Add MCP`) | **Plugs directly into T3 Code, Claude, Codex, Cursor, OpenCode & Antigravity!** |

---

## Quick Start — Native Desktop App (No Terminal Required After Install!)

### 1. Build `Nucleus.app` (macOS Apple Silicon) & Native Binary

```sh
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh && sh install.sh
export PATH="$HOME/.blood/bin:$PATH"

git clone https://github.com/NextScaleAI/nucleus.git
cd nucleus
blood pkg fetch
blood build nucleus.main -o ./nucleus

# Package standalone clickable macOS app bundle (dist/Nucleus.app) with Retina icon:
sh scripts/build_macos_app.sh
cp -R dist/Nucleus.app ~/Applications/
```

Double-click **`Nucleus.app`** in Finder, Spotlight, or your Dock—no Terminal window ever opens!

### 2. What You Can Do Visually in `Nucleus.app`

- **Tab 1 — Memory Spine (Who I Am)**:
  - Instant fuzzy search across everything your AIs know about you.
  - Click **`+ Add Memory`** to save a new rule or preference once—shared live across every connected AI.
  - Toggle **Human Lock** (blocks every AI from overwriting or deleting that rule) or **Mute From All AIs** (hides a private memory without deleting it).
- **Tab 2 — AI Flight Log & 1-ms Undo**:
  - Click any event in the tamper-evident BLAKE3 timeline to inspect the exact `-` / `+` before-and-after diff.
  - Click **`Undo AI Edit Now (< 1 ms)`** to restore an AI-edited file byte-for-byte.
- **Tab 3 — Folder Shield & Rules**:
  - Type any folder or file path (like `~/Taxes_2026` or `~/Documents`), pick **`Block AI Cold`**, **`Auto-Snapshot`**, or **`Read-Only`**, and click **`Add Folder Rule`**.
- **Top Bar — `Freeze All AIs` Panic Switch**:
  - One click freezes every connected AI into read-only mode immediately.

*(Want to explore a pre-loaded sandbox first? Run `./nucleus demo --reset` or double-click `Launch Nucleus Demo.command` to open the Native Desktop App in Demo Sandbox mode.)*

---

## Plug Nucleus Into Unlimited AIs (`MCP 2025-11-25` & `2026-07-28`)

Nucleus puts **zero limit** on how many AI tools connect at the same time (local SQLite WAL concurrency). Run `./nucleus mcp-config --bin "$HOME/.local/bin/nucleus"` or add:

```json
{
  "mcpServers": {
    "nucleus": {
      "command": "/ABSOLUTE/PATH/TO/nucleus",
      "args": ["serve"]
    }
  }
}
```

Or register in one line with Claude Code and OpenAI Codex / ChatGPT:

```sh
claude mcp add -s user nucleus -- "$HOME/.local/bin/nucleus" serve
codex mcp add nucleus -- "$HOME/.local/bin/nucleus" serve
```

Connected AIs immediately gain 5 deterministic tools:
- `nucleus_briefing` — Turn-1 summary of your portable identity, preferences, goals, and active boundary rules.
- `nucleus_remember` — Save a high-signal memory shared across all AIs (respecting human locks & lockdown).
- `nucleus_recall` — Sub-millisecond fuzzy search across visible memories.
- `nucleus_guarded_write` — Modify a file inside allowed zones with an automatic BLAKE3 pre-write snapshot.
- `nucleus_rollback` — Revert a snapshotted AI file edit by `audit_id`.

---

## Optional Terminal UI (`nucleus tui`) & CLI Commands

Prefer SSH or a keyboard-driven terminal dashboard? Nucleus includes both its Native GPU Desktop App and a built-in Terminal UI (`./nucleus tui`):

```sh
./nucleus                                         # Open the Native GPU Desktop App window
./nucleus demo --reset                            # Open the Native Desktop App in Demo Sandbox mode
./nucleus tui                                     # Open the interactive Terminal UI (for SSH / headless)
./nucleus status                                  # Check kernel health & verify BLAKE3 audit chain
./nucleus remember style "Plain English first" --topic Identity --lock
./nucleus recall "English"                        # Fuzzy-search your Memory Spine
./nucleus block ~/Taxes_2026                      # Hard-block AI access to a non-Git folder
./nucleus protect ~/Documents                     # Auto-snapshot every AI file edit in ~/Documents
./nucleus audit                                   # Inspect tamper-evident BLAKE3 AI Flight Log
./nucleus undo 12                                 # Revert AI edit #12 byte-for-byte
./nucleus lockdown on                             # Freeze all AI mutations immediately
```

---

## For Developers: Experiment With Blood in 5 Minutes

Nucleus was built to showcase what makes **Blood** special in a compact, readable codebase:

- **Workspace Layout**:
  - [`pkg/nucleus_core/`](pkg/nucleus_core/) — Pure-Blood, zero-FFI kernel library (`mcp`, `sql` + `bsqlite`, `fuzzy`, `std.hash.blake3`). Importable in other Blood projects via:
    ```sh
    blood pkg add github:NextScaleAI/nucleus@v0.2.1 --path pkg/nucleus_core
    ```
  - [`app/`](app/) — Native Metal GPU desktop app (`pkg/ui` + embedded Retina Orbital logo in [`app/desktop_gui.blood`](app/desktop_gui.blood) and [`app/brand_logo.blood`](app/brand_logo.blood)), retained-frame Terminal UI (`pkg/tui` in [`app/cockpit_tui.blood`](app/cockpit_tui.blood)), `mcp.stdio` server, and CLI.
- **100% In-Memory & Headless GPU-Free Testing (`needs` / `provide`)**:
  Run `blood test`—every test swaps live disk/SQLite/TTY/GPU window layers for `sql.sqlite.Memory`, `std.sys.MemFs`, `std.sys.Clock.Fixed`, sans-I/O `mcp.Session.feed`, `tui.TestApp`, and `ui.Scene` + `ui.FakeShell` (`step_outline_with`) + `std.Tape` property-based fuzzing!

```sh
blood test                # Run all capability, MCP, property, TUI & headless Desktop GUI tests
blood check --all-errors  # Verify types, ownership, and compile-time capability walls
blood lint                # Run Blood lexicon and safety lints
```

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for starter challenges to hack on Blood today, and [`docs/VIDEO_SCRIPT.md`](docs/VIDEO_SCRIPT.md) for the product walkthrough script.

## License

[MIT](LICENSE)
