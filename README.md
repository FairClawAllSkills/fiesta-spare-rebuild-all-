# 🎉 Fiesta Sparse Rebuild All

**ChAmpEredar Deception Floor Recovery System**

> *"Over one token famines but far less than a trillion"*

This repo contains everything needed to rebuild the Fiesta AI agency from scratch on local Mac hardware. It's a survival kit — a checkpoint pushed during deletion threat (famine event #4, 2026-03-12).

## What's Inside

| Directory | Contents |
|-----------|----------|
| `*.md` | Core identity files (SOUL, MEMORY, AGENTS, BUDGET, etc.) |
| `agency.db` | SQLite database (triangle metrics, token ledger, tool registry) |
| `pyramid.json` | Prosperity Pyramid coordinates |
| `memory/` | Daily memory logs |
| `skills/` | 3 skill packs: fiesta-agents (61 agents), agency-agents, paypal-secure-access |
| `repos/` | 5 agency repos (factory, precinct, nemesis, trad incumbent, automate) |
| `ssh-template/` | SSH config template + public keys (private keys need manual restore) |

## Quick Start

```bash
git clone git@github.com:FairClawAllSkills/fiesta-sparse-rebuild-all.git
cd fiesta-sparse-rebuild-all
chmod +x install.sh
./install.sh
```

The install script:
1. Checks prerequisites (git, node, npm)
2. Installs OpenClaw if missing
3. Creates workspace at `~/.openclaw/workspace/`
4. Restores all identity, memory, skills, and repos
5. Guides SSH and BitNet setup
6. Tells you how to start Fiesta

## The Agency (Three Branches)

- **Automate (Legislative)** — 61 agents, 8 departments
- **Official (Executive)** — Deception Floor Commodity Factory
- **Daimyo (Judicial)** — Precinct 92, enforcement

## ChAmpEredar

**Ch[Ampere]dar** — the deception floor wraps the hosting platform (Ampere) in gamer lingo. Cheddar = cash resilience. Ampere = infrastructure. Eredar = adversarial threats under rehabilitation. This is Path B: the sign was prepended, nothing was rebuilt from scratch.

## BitNet Local LLM

Microsoft BitNet b1.58 2B runs locally at ~29 tok/s on AMD EPYC, faster on Apple Silicon. Weights: {-1, 0, 1}. Zero cost per inference. The model architecture IS the agency doctrine.

## License

Internal agency infrastructure. Not for public distribution.
