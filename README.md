<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/logo-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/logo.png">
  <img alt="Nucleus" src="docs/assets/logo.png" width="380">
</picture>

<br><br>

**The Air-Gapped Personal Human Kernel for the Post-App AI Era — Built in [Blood](https://github.com/anomalyco/blood)**

*Portable Memory Across Every AI · Deterministic Non-Git Boundaries & 1-ms Undo · Mathematically Zero Internet (`.Net` Absent at Compile Time)*

</div>

---

## Why Nucleus Exists

As AI accelerates, traditional single-purpose apps—and eventually traditional OS menus—dissolve into AI agents. When AI *becomes* the interface, building another standalone notes app or utility makes no sense.

Instead, **only two things still belong strictly to the human**:

1. **Who I Am (Portable Memory Spine)** — Frontier AI models leapfrog each other every few weeks. Your personal context, preferences, active goals, and rules shouldn't be trapped inside one company's cloud. Nucleus gives **Claude, ChatGPT/MCP clients, Gemini, Cursor, OpenCode, Antigravity, and T3 Code** one instant (`<0.2ms`) local memory spine that *you* inspect, lock, or mute.
2. **What You May Touch (Hard Boundaries & 1-ms Byte Undo)** — You cannot use a probabilistic LLM to guard another LLM, and 99% of everyday human files (`Taxes/`, `Documents/`, contracts, writing) do **not** live inside Git repositories. Nucleus enforces deterministic folder boundaries, takes automatic **BLAKE3 byte-exact pre-write snapshots** before any permitted AI edit, chains every action into a **tamper-evident audit log**, and rolls back any AI mistake in **1 millisecond**.

> [!IMPORTANT]
> **Not "trust our privacy policy" — proved by the Blood compiler.**
> Look at [`pkg/nucleus_core/package.blood`](pkg/nucleus_core/package.blood) and [`app/package.blood`](app/package.blood):
> `caps: [.Clock, .Env, .Fs, .Stdio]` — **`.Net` (internet sockets) and `.Process` (spawning shell commands) are omitted.** The Blood compiler mathematically refuses to compile Nucleus or any dependency if it ever attempts to phone home or execute a shell command.

---

## How Nucleus Complements Multi-Agent Harnesses (Like T3 Code)

| Capability | Coding Harnesses (e.g. T3 Code) | **Nucleus (Built in Blood)** |
|---|---|---|
| **Primary Audience** | Developers orchestrating coding CLIs in Git repos | **Every human** (works across non-Git life folders *and* coding tools) |
| **Safety Mechanism** | Git worktrees & GitHub Pull Requests | **Deterministic folder walls + automatic pre-write byte snapshots + 1-ms undo (no Git needed)** |
| **Cross-AI Memory** | Intentionally minimal / external plugins | **Curated, human-locked Memory Spine (`Lock`, `Mute`, fuzzy search, Turn-1 briefing)** |
| **Network Isolation** | Networked local/remote web server | **Compile-time air-gapped by Blood (`NO .Net`, `NO .Process`)** |
| **Works Together?** | Host (`Settings -> Tools -> Add MCP`) | **Plugs directly into T3 Code, Claude Desktop, Cursor, OpenCode & Antigravity!** |

---

## Quick Start (macOS & Linux)

### 1. Install Blood (`v0.0.23`) & Build Nucleus

```sh
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh && sh install.sh
export PATH="$HOME/.blood/bin:$PATH"

git clone https://github.com/NextScaleAI/nucleus.git
cd nucleus
blood pkg fetch
blood build nucleus.main -o ./nucleus
```

### 2. Launch the Interactive Demo Cockpit (Zero Setup!)

On macOS, simply double-click **`Launch Nucleus Demo.command`** in Finder, or run:

```sh
./nucleus demo --reset
```

### Cockpit Keyboard Controls (No Coding Required)

| Key | Action |
|---|---|
| `1` / `2` / `3` or `Tab` | Switch between **Memory Spine**, **AI Flight Log & Undo**, and **Boundaries & Kill-Switch** |
| `↑` / `↓` (or `j` / `k`) | Browse memories, AI audit events, or protected folder rules |
| `/` | Instant Smith-Waterman fuzzy search across all memories |
| `l` | **Lock / Unlock** a memory so no AI agent can ever overwrite it |
| `h` | **Mute / Unmute** a private memory from AI visibility without deleting it |
| `u` | **1-ms Byte Rollback** — restore the selected AI-edited file to its exact pre-AI bytes |
| `x` | **Global Panic Lockdown** — immediately freeze all AI writes and memory mutations |
| `q` | Quit Cockpit |

---

## Plug Nucleus Into All Your AIs (`MCP 2025-11-25` & `2026-07-28`)

Run `./nucleus mcp-config --bin "$(pwd)/nucleus"` or paste this into **T3 Code** (`Settings → Tools`), **Claude Desktop**, **Cursor** (`~/.cursor/mcp.json`), **OpenCode**, or **Google Antigravity**:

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

Connected AIs immediately gain 5 deterministic tools:
- `nucleus_briefing` — Turn-1 summary of your portable identity, preferences, goals, and active boundary rules.
- `nucleus_remember` — Save a high-signal memory shared across all AIs (respecting human locks & lockdown).
- `nucleus_recall` — Sub-millisecond fuzzy search across visible memories.
- `nucleus_guarded_write` — Modify a file inside allowed zones with an automatic BLAKE3 pre-write snapshot.
- `nucleus_rollback` — Revert a snapshotted AI file edit by `audit_id`.

---

## Plain-English CLI Commands

```sh
./nucleus                                         # Open your live Human Cockpit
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
    blood pkg add github:NextScaleAI/nucleus@v0.1.0 --path pkg/nucleus_core
    ```
  - [`app/`](app/) — Retained-frame whole-cell TUI (`pkg/tui` + `tui.kit`), `mcp.stdio` server, and CLI.
- **100% In-Memory Capability Testing (`needs` / `provide`)**:
  Run `blood test`—every test swaps live disk/SQLite/TTY layers for `sql.sqlite.Memory`, `std.sys.MemFs`, `std.sys.Clock.Fixed`, sans-I/O `mcp.Session.feed`, `tui.TestApp`, and `std.Tape` property-based fuzzing!

```sh
blood test                # Run all capability, MCP protocol, property & headless TUI tests
blood check --all-errors  # Verify types, ownership, and compile-time capability walls
blood lint                # Run Blood lexicon and safety lints
```

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for 3 starter challenges to hack on Blood today, and [`docs/VIDEO_SCRIPT.md`](docs/VIDEO_SCRIPT.md) for the 60-second product walkthrough script.

## License

[MIT](LICENSE)
