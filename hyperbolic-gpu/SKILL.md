---
name: hyperbolic-gpu
description: >
  Manage Hyperbolic GPU cloud instances via the hyperbolic CLI. Use this skill whenever
  the user wants to rent, browse, list, SSH into, or terminate GPU instances on Hyperbolic.
  Triggers on: "hyperbolic", "rent a GPU", "spin up a GPU", "GPU instance", "bare metal GPU",
  "hyperbolic.ai", "rent compute", "H100", "A100" (in the context of renting), "GPU VM",
  "terminate instance", "list instances", "ondemand GPU". Use this skill even if the user
  just asks "how do I get a GPU" or wants to run a training job — they likely need compute.
---

# Hyperbolic GPU Skill

Rent and manage GPU VMs and bare-metal clusters on [Hyperbolic](https://app.hyperbolic.ai/) via the `hyperbolic` CLI. Starts at **$1.49/hr**.

## Pre-flight Checks

Before any operation, verify the CLI is ready:

```bash
# 1. Check CLI is installed
hyperbolic --version

# 2. Check auth is valid (will error if not logged in)
hyperbolic instances
```

If `hyperbolic` is not found, run setup below. If auth fails, run `hyperbolic auth login`.

## Setup (only if CLI not installed)

```bash
# Install (macOS/Linux)
brew install HyperbolicLabs/hyperbolic/hyperbolic

# Or from source (requires Go)
go install github.com/HyperbolicLabs/hyperbolic-cli@latest
```

One-time account setup (direct the user to do these manually):
1. Create account at https://app.hyperbolic.ai/ and verify email
2. Add funds: **Billing > Deposit** (suggest starting with $25)
3. Add SSH key: **Settings > SSH Public Key** — paste their `~/.ssh/id_rsa.pub` or `ed25519.pub`
4. Authenticate: `hyperbolic auth login`

## Core Workflows

### Browse available GPUs
```bash
hyperbolic ondemand
```

### Rent a GPU instance
```bash
# Single GPU VM
hyperbolic rent ondemand --instance-type virtual-machine --gpu-count 1

# Multi-GPU VM (1, 2, 4, or 8)
hyperbolic rent ondemand --instance-type virtual-machine --gpu-count 4

# Bare-metal cluster with InfiniBand
hyperbolic rent ondemand --instance-type bare-metal --network-type infiniband --gpu-count 16
```

### Manage running instances
```bash
# List all instances (shows instance IDs, IPs, status)
hyperbolic instances

# Terminate (get instance-id from above)
hyperbolic terminate <instance-id>
```

### SSH into an instance
```bash
# Use IP/hostname from `hyperbolic instances` output
ssh user@<instance-ip>
```

## Instance Selection Guide

| Need | Type | GPU Count | Command |
|------|------|-----------|---------|
| Dev / inference | `virtual-machine` | 1-2 | `--instance-type virtual-machine --gpu-count 1` |
| Fine-tuning | `virtual-machine` | 4-8 | `--instance-type virtual-machine --gpu-count 8` |
| Distributed training | `bare-metal` | 8-32+ | `--instance-type bare-metal --gpu-count 16` |
| HPC with fast interconnect | `bare-metal` + `infiniband` | 8+ | `--instance-type bare-metal --network-type infiniband --gpu-count 16` |

Network types (bare-metal only): `infiniband` (low-latency, for NCCL) or `ethernet` (standard).

## Important

- **Billing is by the second.** Always terminate instances when done to stop charges.
- **SSH keys must be added before renting.** If SSH fails post-rental, the user missed this step.
- Run `hyperbolic --help` or `hyperbolic rent --help` for full flag details.

## References

- [CLI command reference](references/cli-reference.md) — all commands and flags
- [Troubleshooting guide](references/troubleshooting.md) — common errors and fixes
- Dashboard: https://app.hyperbolic.ai/
- Docs: https://docs.hyperbolic.xyz
- GitHub: https://github.com/HyperbolicLabs/hyperbolic-cli
