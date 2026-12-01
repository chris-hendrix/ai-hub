# ai-hub

Shared coding-agent hub. Tracks configuration for **opencode**, **pi**, and **Codex**, plus custom skills in one repo.

Also available via [skills.sh](https://skills.sh).

## What's here

| Dir | Contents | Install |
|-----|----------|---------|
| `harness/.codex/` | Codex settings: `config.toml`, `rules/default.rules` | file links in `~/.codex` (runtime and credentials stay there) |
| `harness/.opencode/` | opencode home: `opencode.json`, `agents/` (deep, fast, orchestrate), `skills/` | `~/.opencode` + `~/.config/opencode` symlinks |
| `harness/.pi/` | pi home: `agent/settings.json` (tiers — each tier is a mode), `agent/agents/` (deep/mid/fast/view), `agent/extensions/` (modes.ts), `agent/skills/` | `~/.pi` symlink |
| `skills/` | Shared custom skills — source of truth for agents (currently `rpi`, `ytm`, and `gog`) | intra-repo links; `rpi` and `ytm` also linked into `~/.agents/skills` for Codex |
| `.env.example` | Required env vars (`CONTEXT7_API_KEY`, etc.) | copy to `~/.zshrc` or export |

## Agents (opencode)

| Agent | Model | Purpose |
|-------|-------|---------|
| **deep** | deepseek-v4-pro | Complex tasks: implementation, debugging, architecture, code review |
| **fast** | deepseek-v4-flash | Simple tasks: file search, basic edits, lint fixes, lookups |
| **orchestrate** | deepseek-v4-pro | Central dispatch: plans, delegates, and verifies all work |

Note: `view` was merged/removed — image analysis is handled by `deep`/`fast`.

## Pi tier modes

pi (`harness/.pi/agent/`) has three tier modes — deep, mid, fast — switched via Shift+Tab or `/mode`, and it reopens in whichever one you left off in. Each tier with a same-named agent file (`agent/agents/*.md`) gets that file as the single source of truth for its instructions, tools, and status `color`; each mode resolves its model through `subagents.agentOverrides.<tier>.model` in `agent/settings.json`. Start mode follows `--preset` → `defaultMode` → last mode (remembered in `agent/mode-state.json`) → vanilla. A mode's `color` — agent frontmatter `color: error`, or `modes.<name>.color: "#7aa2f7"` in settings — tints the `mode:<name>` status line (deep red, mid blue, fast green). Colored *text* is the default because theme tokens clear AA on both light and dark terminals without tuning; `block: true` paints the color as a background badge instead, with black or white text whichever contrasts better. Delegation is down-only: deep → mid/fast, mid → fast, fast → fast; the `view` tier still serves subagents but is listed in `hiddenModes`, so it stays out of the mode cycle.

## Codex model presets

`harness/.codex/config.toml` opens the preset picker with **F8** and defines four numbered shortcuts: **1 Sol Low**, **2 Sol Medium**, **3 Sol High**, and **4 Astra High**. In the Codex CLI, press F8 and choose a number to switch models in the current chat.

## Skills

| Skill | Description |
|-------|-------------|
| **rpi** | Brainstorm, Plan, Evaluate, Grill, Implement workflow |

### Install via skills.sh

```bash
# All hub skills
npx skills add chris-hendrix/ai-hub

# Single skill
npx skills add chris-hendrix/ai-hub --skill rpi
```

Hub skills are also available in `skills/`. `rpi` and `ytm` are linked for Codex through `~/.agents/skills`, which Codex uses for global skills. The installer leaves other `.agents` skills and `~/.claude/skills` alone.

## Install

### Fresh machine (no existing homes)

```bash
git clone https://github.com/chris-hendrix/ai-hub.git ~/git/ai-hub
cd ~/git/ai-hub
make install            # links opencode/pi homes, Codex settings, and rpi/ytm global skills
# or: ./install.sh install
# or install Codex settings and skills only: make codex
```

### Existing machine (homes already on disk)

```bash
# Close running opencode / pi sessions first
make migrate            # backups → move content into repo → flip symlinks
# Backups land at ~/.opencode.bak-*, ~/.config/opencode.bak-*, ~/.pi.bak-*; Codex file backups stay beside their originals
# Verify with: opencode --version && opencode debug config | head -20
# Delete backups only after verifying. Restore via: make uninstall  (if symlinks still point into repo)
```

### Maintenance

```bash
make repair             # fix managed home, Codex settings, and skill links
make uninstall          # remove hub symlinks; restore .bak-* if present
make install            # idempotent — safe to re-run
```

Legacy alias: `make opencode` still works (→ `make install`).

## Hazard: `git clean -fdx`

Because whole home dirs are symlinked into the repo, `git clean -fdx` inside `ai-hub` would **delete gitignored secrets/sessions/binary** living under `harness/` (e.g. `auth.json`, `~/.opencode/bin/opencode`).

- Do: `git clean -fd` (without `-x`) to keep ignored files, or `git clean -fdx --dry-run` to preview.
- Backups from `migrate` live at `~/.opencode.bak-*` etc. — keep them until verified.

See `AGENTS.md` for the full symlink topology and "never commit" rules.
