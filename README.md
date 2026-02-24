# Hyperbolic GPU Skill for Claude Code

A [Claude Code](https://docs.anthropic.com/en/docs/claude-code) skill that lets you rent, manage, and terminate GPU instances on [Hyperbolic](https://app.hyperbolic.ai/) directly from your terminal.

## What It Does

When you mention GPUs, compute, or Hyperbolic in a conversation with Claude Code, this skill activates and helps you:

- Browse available GPU instances and pricing
- Rent VMs (1-8 GPUs) or bare-metal clusters (8-32+ GPUs)
- List and manage running instances
- SSH into instances
- Terminate instances to stop billing

## Installation

### Method 1: Symlink (recommended for staying up-to-date)

```bash
git clone https://github.com/HyperbolicLabs/hyperbolic-claude-skill.git
ln -s "$(pwd)/hyperbolic-claude-skill/hyperbolic-gpu" ~/.claude/skills/hyperbolic-gpu
```

### Method 2: Copy

```bash
git clone https://github.com/HyperbolicLabs/hyperbolic-claude-skill.git
cp -r hyperbolic-claude-skill/hyperbolic-gpu ~/.claude/skills/
```

### Method 3: Download `.skill` file

1. Download `hyperbolic-gpu.skill` from the [Releases](https://github.com/HyperbolicLabs/hyperbolic-claude-skill/releases) page
2. Install via Claude Code: **Settings > Skills > Install from file**

## Prerequisites

Before using this skill, you need:

1. **Hyperbolic CLI** installed:
   ```bash
   brew install HyperbolicLabs/hyperbolic/hyperbolic
   ```

2. **Hyperbolic account** at https://app.hyperbolic.ai/ with:
   - Verified email
   - Funds deposited (Billing > Deposit)
   - SSH public key uploaded (Settings > SSH Public Key)

3. **Authenticated CLI**:
   ```bash
   hyperbolic auth login
   ```

## Usage Examples

Once installed, just talk to Claude Code naturally:

- "Rent me a single GPU for testing"
- "What GPUs are available on Hyperbolic?"
- "I need 8 A100s for distributed training"
- "List my running instances"
- "Terminate all my Hyperbolic instances"
- "How do I get a GPU?"

Claude will handle the CLI commands for you.

## Building the `.skill` Package

To package for distribution:

```bash
./build.sh
```

This creates `hyperbolic-gpu.skill` — a ZIP archive that can be shared and installed by others.

## Links

- [Hyperbolic Dashboard](https://app.hyperbolic.ai/)
- [Hyperbolic Docs](https://docs.hyperbolic.xyz)
- [Hyperbolic CLI GitHub](https://github.com/HyperbolicLabs/hyperbolic-cli)
- [Claude Code Skills Docs](https://docs.anthropic.com/en/docs/claude-code)

## License

MIT
