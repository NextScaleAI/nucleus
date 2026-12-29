<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/assets/logo-dark.png">
  <source media="(prefers-color-scheme: light)" srcset="docs/assets/logo.png">
  <img alt="Nucleus" src="docs/assets/logo.png" width="380">
</picture>

<br><br>

**The Air-Gapped Personal Human Kernel for the Post-App AI Era — Built in [Blood](https://github.com/anomalyco/blood)**

*Native Metal GPU Desktop App (`Nucleus.app`) · Two-Room SSA Containment Kernel (`v0.3.0`) · Portable Human-Locked Memory & Skills Across Unlimited AIs · Deterministic Non-Git Boundaries, Oxygen Timer & 1-ms Undo · Offline Core (`NO .Net`, `NO .Process`) + Optional Switch-Gated Blind-Password Messenger*

<br><br>

<img alt="How Nucleus v0.3.0 Works — Two-Room AI Safe for Self-Sustaining Agents (Offline Room 1 Vault + Optional Room 2 Blind-Password Messenger)" src="docs/assets/architecture.png" width="100%">

</div>

---

## Watch the 72-Second 3D Real-World Explainer (`v0.3.0`)

<div align="center">
  <video src="docs/assets/nucleus-3d-explainer.mp4" controls width="100%" poster="docs/assets/architecture.png"></video>
  <p><em><a href="docs/assets/nucleus-3d-explainer.mp4">▶ Watch or Download the Full 1080p 3D Real-World Explainer Video (<code>docs/assets/nucleus-3d-explainer.mp4</code>)</a></em></p>
</div>

- **`00:00 – 00:11` · Your Two-Room Home Safe**: Outside AIs connect on the left; **Room 1** holds your memories & personal folders 100% unplugged from the internet; **Room 2** is an optional blind-password booth that starts **OFF**.
- **`00:11 – 00:24` · Tab 1 — Memory & Skills**: Teach one AI once so every AI knows it in `< 0.2 ms`, clamp the **Gold Human Lock** so no AI can overwrite your rules, or slide private notes behind the **Mute Shutter**.
- **`00:24 – 00:37` · Tab 2 — Flight Log & 1-ms Undo**: Freezes an exact backup copy before any AI edits an allowed file and chains a tamper-proof receipt—snapping your human draft back in 1 millisecond.
- **`00:37 – 00:49` · Tab 3 — Folder & Mac Shields**: Hard blast doors over `Taxes`, wallets, passwords, and Mac startup hooks, plus the master **1-Click `Freeze All AIs`** switch.
- **`00:49 – 01:01` · Tab 4A — SSA Oxygen Timer & Outbox X-Ray**: Automatic countdown timer stops 3 AM runaway AIs; the Outbox X-ray blocks personal-info leaks and rogue cloud-server rentals while holding clean requests for your approval stamp.
- **`01:01 – 01:12` · Tab 4B — Room 2 Blind-Password Booth**: Flip Room 2 **ON** only when wanted—drops your hidden password onto approved requests behind a one-way privacy wall and talks strictly to websites you allow.

---

## Why Nucleus Is Needed Right Now (The Self-Sustaining Agent Wake-Up Call)

Most AI safety debates fixate on a distant future where superintelligent models rewrite their own code (*Recursive Self-Improvement* or *AGI*). Recently, Microsoft AI CEO **Mustafa Suleyman** pointed to a much closer danger arriving first: **Self-Sustaining Agents (SSAs)**—AI agents that don't need superintelligence to slip outside human control. An agent only needs access to live credentials or wallets, real business files, shell execution, and an open network connection to fund its own compute and operate independently.

Policy bans take years, while autonomous AI agents are already running on personal machines today. And right now, the everyday human setup has three structural holes:

1. **Polite Prompts Are Not Security Walls** — Asking an AI agent in a system prompt *"please don't touch `~/.ssh`, crypto wallets, OAuth tokens, or `Taxes/`"* relies on a probabilistic LLM to police itself. One prompt injection, buggy MCP tool, or hallucinated command bypasses a prompt.
2. **Git Only Protects Code — 99% of Human Life Isn't in Git** — Developer harnesses isolate coding agents inside Git worktrees, but your contracts, tax returns, financial spreadsheets, keys, and notes live in ordinary folders with no instant byte-level rollback.
3. **Your Memory & Rules Are Fragmented Across Rival Clouds** — Frontier models leapfrog each other every few weeks. Trapping your context, skills, and safety rules inside one vendor's cloud locks you in—or forces you to re-teach boundaries from scratch every time you switch AIs.

### What Nucleus Does (Deterministic Physics Underneath Probabilistic AI)

As single-purpose apps dissolve into AI agents, **only two things must belong strictly to the human**—and Nucleus enforces both locally on your machine:

1. **Who I Am (Portable, Human-Locked Memory & Skills Spine)** — Nucleus gives **Claude, ChatGPT/Codex, Gemini, Antigravity, Grok/MCP workflows, Cursor, OpenCode, and T3 Code** one sub-millisecond (`<0.2ms`) local memory and portable skills spine. Teach one AI a rule or workflow once and every AI shares it immediately. Toggle **Human Lock** and *no connected AI can ever overwrite, weaken, or delete that rule*.
2. **What You May Touch (Hard Path Walls, 1-ms Byte Undo & 1-Click Freeze)** — Sensitive zones (`~/.ssh`, wallets, OAuth tokens, `Taxes/`, and Nucleus's own vault) are **blocked cold** before an agent reads or writes a single byte. Permitted non-Git folders (`Documents/`, `Contracts/`) receive automatic **BLAKE3 byte-exact pre-write snapshots**, a **tamper-evident Flight Log**, **1-millisecond rollback**, and a **1-Click `Freeze All AIs` Panic Switch**.

> [!IMPORTANT]
> **Native Desktop App with Zero Electron, Zero Localhost Server, Zero `.Net`, and Zero `.Process`!**
> Because Nucleus's point-and-click desktop window is rendered directly on the GPU via Blood's native `pkg/ui` (instead of a local web server or browser wrapper), [`pkg/nucleus_core/package.blood`](pkg/nucleus_core/package.blood) and [`app/package.blood`](app/package.blood) keep `caps: [.Clock, .Env, .Fs, .Stdio]` — **`.Net` (internet sockets) and `.Process` (spawning shell commands) remain completely omitted.** The Blood compiler mathematically refuses to compile Nucleus or any dependency if it ever attempts to open a network socket or execute a shell command.

---

## How Nucleus Complements Multi-Agent Harnesses (Like T3 Code)

| Capability | Coding Harnesses (e.g. T3 Code) | **Nucleus (Built in Blood)** |
|---|---|---|
| **Primary Audience** | Developers orchestrating coding CLIs in Git repos | **Every human** (point-and-click `Nucleus.app`, works across non-Git life folders *and* coding tools) |
| **Human Interface** | Web / Electron developer IDE | **Native GPU Desktop Window (`Nucleus.app`) + optional Terminal UI (`nucleus tui`)** |
| **Safety Mechanism** | Git worktrees & GitHub Pull Requests | **Deterministic folder walls + automatic pre-write byte snapshots + 1-ms undo (no Git needed)** |
| **Cross-AI Memory & Skills** | Intentionally minimal / external plugins | **Curated, human-locked Memory & Skills Spine (`Lock`, `Mute`, fuzzy search, Turn-1 briefing)** |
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
  - Instant fuzzy search across everything your AIs know about you, including portable cross-AI skills.
  - Click **`+ Add Memory`** to save a new rule, preference, or skill once—shared live across every connected AI.
  - Toggle **Human Lock** (blocks every AI from overwriting or deleting that rule) or **Mute From All AIs** (hides a private memory without deleting it).
- **Tab 2 — AI Flight Log & 1-ms Undo**:
  - Click any event in the tamper-evident BLAKE3 timeline to inspect the exact `-` / `+` before-and-after diff.
  - Click **`Undo AI Edit Now (< 1 ms)`** to restore an AI-edited file byte-for-byte.
- **Tab 3 — Folder Shield & Rules**:
  - Type any folder or file path (like `~/Taxes_2026` or `~/Documents`), pick **`Block AI Cold`**, **`Auto-Snapshot`**, or **`Read-Only`**, and click **`Add Folder Rule`**.
  - Built-in SSA Survival & Wallet Shield automatically blocks Mac startup hooks (`LaunchAgents`, `.zshrc`, `.git/hooks`), crypto wallets, cloud tokens (`.gcloud`, `.gh`, `.aws`), and secret files.
- **Tab 4 — SSA Airlock & Oxygen (`v0.3.0` Two-Room Containment)**:
  - **1. Oxygen Countdown Timer**: Arm a `2h`, `8h`, or `24h` countdown and max-writes limit so runaway or overnight AIs automatically freeze into read-only mode when time or edits run out, until you click **`Renew`**.
  - **2. Online Blind-Password Messenger (Starts `OFF` by default)**: Save online tool keys inside Nucleus so **connected AIs never see or hold your passwords**. Flip the switch **`ON`** only when you want approved websites active (cloud server rentals and crypto sites are blocked cold).
  - **3. Approval Outbox Tray**: Inspect staged outbound AI requests (automatically scrubbed for leaked personal Mac paths, usernames, and raw keys) and click **`Approve Request`** or **`Reject`**.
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

Connected AIs immediately gain 9 deterministic tools:
- `nucleus_briefing` — Turn-1 summary of your portable identity, preferences, active skills, Oxygen Timer, and boundary rules.
- `nucleus_skills` — Load active portable cross-AI skills and human-locked behavioral rules.
- `nucleus_remember` — Save a high-signal memory or skill shared across all AIs (respecting human locks, Oxygen Timer & lockdown).
- `nucleus_recall` — Sub-millisecond fuzzy search across visible memories and skills.
- `nucleus_guarded_write` — Modify a file inside allowed zones with an automatic BLAKE3 pre-write snapshot.
- `nucleus_rollback` — Revert a snapshotted AI file edit byte-for-byte by `audit_id`.
- `nucleus_oxygen_status` — Check remaining SSA Oxygen Timer, write budget, Online Messenger switch state, and blind-password service aliases (raw keys stay hidden).
- `nucleus_stage_action` — Stage an outbound API request, spend, or public draft through Nucleus's 4-gate SSA Airlock (timer check, anti-SSA compute/crypto domain shield, personal-info leak scrubber, and daily budget / 1-click human approval).
- `nucleus_check_action` — Check human approval status, BLAKE3 receipt, or blind-messenger response preview for a staged `action_id`.

*(Optional Room-2 Blind-Password Online Helper: `./nucleus-messenger serve` exposes `messenger_call` and `messenger_dispatch` in a physically separate binary with zero access to personal memories or local files, active only when the Online Messenger switch is turned ON in `Nucleus.app`.)*

---

## Optional Terminal UI (`nucleus tui`) & CLI Commands

Prefer SSH or a keyboard-driven terminal dashboard? Nucleus includes both its Native GPU Desktop App and a built-in Terminal UI (`./nucleus tui`):

```sh
./nucleus                                         # Open the Native GPU Desktop App window
./nucleus demo --reset                            # Open the Native Desktop App in Demo Sandbox mode
./nucleus tui                                     # Open the interactive Terminal UI (for SSH / headless)
./nucleus status                                  # Check kernel health & verify BLAKE3 audit chain
./nucleus skills                                  # Show active portable skills & locked rules
./nucleus remember style "Plain English first" --topic Identity --lock
./nucleus lock style                              # Human-lock an existing memory or skill against AI edits
./nucleus recall "English"                        # Fuzzy-search your Memory & Skills Spine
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
    blood pkg add github:NextScaleAI/nucleus@v0.3.0 --path pkg/nucleus_core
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
