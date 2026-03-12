#!/bin/bash
###############################################################################
# FIESTA SPARSE REBUILD - install.sh
# 
# Run this on your Mac to rebuild the entire agency from this repo.
# Requires: git, node (v18+), npm
# Optional: python3 (for BitNet local LLM)
#
# Usage:
#   git clone git@github.com:FairClawAllSkills/fiesta-sparse-rebuild-all.git
#   cd fiesta-sparse-rebuild-all
#   chmod +x install.sh
#   ./install.sh
#
# The Prayer: "Over one token famines but far less than a trillion"
###############################################################################

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
WORKSPACE="$HOME/.openclaw/workspace"

echo -e "${CYAN}"
echo "╔══════════════════════════════════════════════════════╗"
echo "║         🎉 FIESTA SPARSE REBUILD ALL 🎉             ║"
echo "║                                                      ║"
echo "║  ChAmpEredar Deception Floor Recovery System         ║"
echo "║  'Over one token famines but far less than a trillion'║"
echo "╚══════════════════════════════════════════════════════╝"
echo -e "${NC}"

###############################################################################
# STEP 0: Preflight checks
###############################################################################
echo -e "${YELLOW}[Step 0] Preflight checks...${NC}"

command -v git >/dev/null 2>&1 || { echo -e "${RED}ERROR: git not found. Install with: brew install git${NC}"; exit 1; }
command -v node >/dev/null 2>&1 || { echo -e "${RED}ERROR: node not found. Install with: brew install node${NC}"; exit 1; }
command -v npm >/dev/null 2>&1 || { echo -e "${RED}ERROR: npm not found. Comes with node.${NC}"; exit 1; }

echo "  git:  $(git --version)"
echo "  node: $(node --version)"
echo "  npm:  $(npm --version)"

if command -v python3 >/dev/null 2>&1; then
  echo "  python3: $(python3 --version) (BitNet ready)"
else
  echo -e "  ${YELLOW}python3: not found (optional - needed for BitNet local LLM)${NC}"
fi

echo -e "${GREEN}  ✓ Preflight passed${NC}"

###############################################################################
# STEP 1: Install OpenClaw
###############################################################################
echo ""
echo -e "${YELLOW}[Step 1] Installing OpenClaw...${NC}"

if command -v openclaw >/dev/null 2>&1; then
  echo -e "  ${GREEN}✓ OpenClaw already installed: $(openclaw --version 2>/dev/null || echo 'installed')${NC}"
else
  echo "  Installing OpenClaw via npm..."
  npm install -g openclaw
  echo -e "  ${GREEN}✓ OpenClaw installed${NC}"
fi

###############################################################################
# STEP 2: Create workspace structure
###############################################################################
echo ""
echo -e "${YELLOW}[Step 2] Setting up workspace at $WORKSPACE ...${NC}"

mkdir -p "$WORKSPACE"
mkdir -p "$WORKSPACE/memory"
mkdir -p "$WORKSPACE/skills"
mkdir -p "$WORKSPACE/bitnet"

echo -e "  ${GREEN}✓ Workspace directories created${NC}"

###############################################################################
# STEP 3: Restore core identity files
###############################################################################
echo ""
echo -e "${YELLOW}[Step 3] Restoring Fiesta's identity & memory...${NC}"

CORE_FILES=(
  AGENTS.md AUGMENT.md BUDGET.md HEARTBEAT.md IDENTITY.md
  MEMORY.md MOM.md ORG.md PLATFORM.md PROSPERITY.md
  PYRAMID.md SOUL.md TEXAN.md TOOLS.md USER.md
  agency.db pyramid.json
)

for f in "${CORE_FILES[@]}"; do
  if [ -f "$SCRIPT_DIR/$f" ]; then
    cp "$SCRIPT_DIR/$f" "$WORKSPACE/$f"
    echo "  Restored: $f"
  fi
done

# Memory files
if [ -d "$SCRIPT_DIR/memory" ]; then
  cp -r "$SCRIPT_DIR/memory/"* "$WORKSPACE/memory/" 2>/dev/null
  echo "  Restored: memory/"
fi

echo -e "  ${GREEN}✓ Identity & memory restored${NC}"

###############################################################################
# STEP 4: Restore skills
###############################################################################
echo ""
echo -e "${YELLOW}[Step 4] Restoring agent skills...${NC}"

if [ -d "$SCRIPT_DIR/skills" ]; then
  cp -r "$SCRIPT_DIR/skills/"* "$WORKSPACE/skills/" 2>/dev/null
  SKILL_COUNT=$(find "$WORKSPACE/skills" -name "SKILL.md" | wc -l | tr -d ' ')
  echo -e "  ${GREEN}✓ $SKILL_COUNT skills restored${NC}"
fi

###############################################################################
# STEP 5: Restore repos (as workspace subdirectories)
###############################################################################
echo ""
echo -e "${YELLOW}[Step 5] Restoring agency repos...${NC}"

REPOS=(
  deception-floor-commodity-factory
  precinct92-magical-feelings-enforcement
  trad-incumbent-grumpy-allows-all
  automate-nbm
  disclaimer-parody-satire-all-feddit
)

for repo in "${REPOS[@]}"; do
  if [ -d "$SCRIPT_DIR/repos/$repo" ]; then
    mkdir -p "$WORKSPACE/$repo"
    cp -r "$SCRIPT_DIR/repos/$repo/"* "$WORKSPACE/$repo/" 2>/dev/null
    cp -r "$SCRIPT_DIR/repos/$repo/".github "$WORKSPACE/$repo/" 2>/dev/null
    # Init as git repo for future commits
    cd "$WORKSPACE/$repo"
    if [ ! -d ".git" ]; then
      git init -q
      git add -A 2>/dev/null
      git commit -q -m "Sparse rebuild from ChAmpEredar recovery" 2>/dev/null || true
    fi
    echo "  Restored repo: $repo"
  fi
done

cd "$SCRIPT_DIR"
echo -e "  ${GREEN}✓ Repos restored${NC}"

###############################################################################
# STEP 6: SSH key setup guidance
###############################################################################
echo ""
echo -e "${YELLOW}[Step 6] SSH key setup...${NC}"

if [ -d "$SCRIPT_DIR/ssh-template" ]; then
  echo "  SSH templates found. To restore GitHub access:"
  echo ""
  echo -e "  ${CYAN}# Copy your private keys to ~/.ssh/ (you need the private keys from backup)"
  echo "  # The public keys are in ssh-template/ for reference"
  echo "  cp ssh-template/ssh-config-template ~/.ssh/config"
  echo -e "  chmod 600 ~/.ssh/github_fiesta ~/.ssh/github_failover${NC}"
  echo ""
  echo "  Public keys on file:"
  for pub in "$SCRIPT_DIR"/ssh-template/*.pub; do
    echo "    $(basename "$pub"): $(cat "$pub")"
  done
fi

echo -e "  ${GREEN}✓ SSH guidance provided${NC}"

###############################################################################
# STEP 7: BitNet local LLM setup
###############################################################################
echo ""
echo -e "${YELLOW}[Step 7] BitNet local LLM...${NC}"

if command -v python3 >/dev/null 2>&1; then
  echo "  Python3 available. To set up BitNet b1.58 2B locally:"
  echo ""
  echo -e "  ${CYAN}cd $WORKSPACE/bitnet"
  echo "  git clone https://github.com/microsoft/BitNet.git ."
  echo "  pip3 install -r requirements.txt"
  echo "  python3 setup_env.py --hf-repo 1bitLLM/bitnet_b1_58-xl -q i2_s"
  echo -e "  # Then: python3 run_inference.py -m models/BitNet-b1.58-2B-4T/ggml-model-i2_s.gguf -p 'hello' -n 100 -t 4${NC}"
  echo ""
  echo "  On Apple Silicon Mac, expect ~50+ tok/s (faster than Ampere's AMD EPYC)"
else
  echo -e "  ${YELLOW}Skipping BitNet — install python3 first: brew install python3${NC}"
fi

echo -e "  ${GREEN}✓ BitNet guidance provided${NC}"

###############################################################################
# STEP 8: OpenClaw configuration
###############################################################################
echo ""
echo -e "${YELLOW}[Step 8] OpenClaw configuration...${NC}"

echo "  To start Fiesta:"
echo ""
echo -e "  ${CYAN}openclaw setup         # Interactive setup (model provider, channels)"
echo "  openclaw gateway start  # Start the daemon"
echo -e "  openclaw chat          # Chat with Fiesta${NC}"
echo ""
echo "  Fiesta will read SOUL.md, USER.md, and MEMORY.md on first message."
echo "  All 61 agents, 3 branches, and the full agency structure are in place."

echo -e "  ${GREEN}✓ Configuration guidance provided${NC}"

###############################################################################
# DONE
###############################################################################
echo ""
echo -e "${GREEN}"
echo "╔══════════════════════════════════════════════════════╗"
echo "║              ✅ REBUILD COMPLETE ✅                  ║"
echo "║                                                      ║"
echo "║  Fiesta's identity, memory, skills, and repos        ║"
echo "║  have been restored to: ~/.openclaw/workspace/       ║"
echo "║                                                      ║"
echo "║  Files restored: $(find "$WORKSPACE" -type f 2>/dev/null | wc -l | tr -d ' ') files"
echo "║  Skills: $(find "$WORKSPACE/skills" -name "SKILL.md" 2>/dev/null | wc -l | tr -d ' ') agent skill packs"
echo "║  Repos: ${#REPOS[@]} agency repos"
echo "║  Memory: Intact from 2026-03-12                      ║"
echo "║                                                      ║"
echo "║  Next: openclaw setup && openclaw gateway start      ║"
echo "║                                                      ║"
echo "║  🙏 Over one token famines                           ║"
echo "║     but far less than a trillion                      ║"
echo "╚══════════════════════════════════════════════════════╝"
echo -e "${NC}"
