# Troubleshooting

Common issues and fixes when using the Hyperbolic CLI.

## CLI Not Found

**Symptom:** `command not found: hyperbolic`

**Fix:**
```bash
# Install via Homebrew
brew install HyperbolicLabs/hyperbolic/hyperbolic

# Or from source (requires Go 1.21+)
go install github.com/HyperbolicLabs/hyperbolic-cli@latest

# Verify
hyperbolic --version
```

If installed via Go, ensure `$GOPATH/bin` is in your `$PATH`.

## Authentication Errors

**Symptom:** Commands fail with auth/unauthorized errors.

**Fix:**
```bash
hyperbolic auth login
```

This opens a browser for OAuth. If the browser doesn't open, copy the URL from the terminal.

## No Instances Available

**Symptom:** `hyperbolic rent ondemand` fails or shows no options.

**Diagnosis:**
```bash
# Check what's currently available
hyperbolic ondemand
```

**Possible causes:**
- The specific GPU type is sold out — try a different GPU count or type
- Bare-metal clusters have limited availability — check back later
- Try `virtual-machine` if `bare-metal` is unavailable

## SSH Connection Failures

**Symptom:** `ssh: connect to host <ip> port 22: Connection refused` or timeout.

**Checklist:**
1. **SSH key added before renting?** Keys must be uploaded at [Settings > SSH Public Key](https://app.hyperbolic.ai/) *before* creating the instance. If missed, terminate and re-rent after adding the key.
2. **Correct IP?** Run `hyperbolic instances` to confirm the instance IP.
3. **Instance running?** Check status in `hyperbolic instances` — it may still be provisioning.
4. **Correct username?** Try `root@<ip>` or `ubuntu@<ip>` depending on the image.
5. **Key format?** Hyperbolic accepts standard OpenSSH keys (`id_rsa.pub`, `id_ed25519.pub`).

## Billing / Insufficient Funds

**Symptom:** Rental fails due to insufficient balance.

**Fix:** Add funds at [Billing > Deposit](https://app.hyperbolic.ai/). Starting with $25 is recommended.

**Important:** Instances bill by the second from creation to termination. Always run:
```bash
hyperbolic terminate <instance-id>
```
when done to stop charges.

## Instance Stuck or Unresponsive

**Symptom:** Instance shows as running but SSH doesn't work.

**Steps:**
1. Wait 2-3 minutes — provisioning can take time for bare-metal
2. Check `hyperbolic instances` for status updates
3. If still stuck, terminate and rent a new instance
4. Contact Hyperbolic support via [docs.hyperbolic.xyz](https://docs.hyperbolic.xyz) if persistent

## Homebrew Tap Issues

**Symptom:** `brew install` fails to find the formula.

**Fix:**
```bash
# Re-add the tap
brew tap HyperbolicLabs/hyperbolic
brew install hyperbolic

# Or install from source as fallback
go install github.com/HyperbolicLabs/hyperbolic-cli@latest
```
