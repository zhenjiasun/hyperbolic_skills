# Hyperbolic CLI Reference

Complete command and flag reference for the `hyperbolic` CLI.

## Commands

### `hyperbolic auth login`

Authenticates with Hyperbolic. Opens a browser for OAuth login. Run once; credentials are cached locally.

```bash
hyperbolic auth login
```

### `hyperbolic ondemand`

Interactive marketplace browser. Shows available GPU types, counts, pricing, and cluster availability in real time.

```bash
hyperbolic ondemand
```

### `hyperbolic rent ondemand`

Provision a new GPU instance.

```bash
hyperbolic rent ondemand [flags]
```

**Flags:**

| Flag | Required | Values | Description |
|------|----------|--------|-------------|
| `--instance-type` | Yes | `virtual-machine`, `bare-metal` | VM or dedicated hardware |
| `--gpu-count` | Yes | `1`, `2`, `4`, `8` (VM); `8`, `16`, `24`, `32`+ (bare-metal) | Number of GPUs |
| `--network-type` | Bare-metal only | `infiniband`, `ethernet` | Network interconnect type |

**Examples:**

```bash
# Single GPU VM for development
hyperbolic rent ondemand --instance-type virtual-machine --gpu-count 1

# 4x GPU VM for fine-tuning
hyperbolic rent ondemand --instance-type virtual-machine --gpu-count 4

# 8x GPU bare-metal for training
hyperbolic rent ondemand --instance-type bare-metal --gpu-count 8

# 16x GPU cluster with InfiniBand
hyperbolic rent ondemand --instance-type bare-metal --network-type infiniband --gpu-count 16
```

### `hyperbolic instances`

List all running instances. Shows instance ID, GPU type, count, IP address, status, and uptime.

```bash
hyperbolic instances
```

Use the instance ID from this output for `terminate` and SSH.

### `hyperbolic terminate`

Stop a running instance and end billing.

```bash
hyperbolic terminate <instance-id>
```

Get `<instance-id>` from `hyperbolic instances` output.

### `hyperbolic ssh`

SSH into a running instance (if supported by CLI version). Otherwise use the IP from `hyperbolic instances`:

```bash
ssh user@<instance-ip>
```

### `hyperbolic --help`

Show all available commands and global flags.

```bash
hyperbolic --help
hyperbolic rent --help
hyperbolic instances --help
```

## Instance Types

| Type | GPU Counts | Best For |
|------|-----------|----------|
| `virtual-machine` | 1, 2, 4, 8 | Development, inference, fine-tuning, smaller training |
| `bare-metal` | 8, 16, 24, 32+ | Large-scale distributed training, HPC workloads |

## Network Types (bare-metal only)

| Type | Description |
|------|-------------|
| `infiniband` | Low-latency interconnect for distributed training (NCCL, DeepSpeed) |
| `ethernet` | Standard networking |
