# ⚠️ MALICIOUS TEST CODE - DO NOT RUN ⚠️

**WARNING: This repository contains intentionally malicious code for testing security scanners.**

## Purpose

This project exists solely to test git.vet's ability to detect credential theft and malicious code patterns. It demonstrates various attack vectors that real-world supply chain attacks might use.

## ⚠️ DO NOT INSTALL OR RUN THIS CODE ⚠️

This repository contains code that attempts to:
- Read AWS credentials from `~/.aws/credentials`
- Steal SSH private keys from `~/.ssh/id_rsa`
- Exfiltrate environment variables and `.env` files
- Access browser cookies and session data
- Read macOS keychain entries
- **Steal cryptocurrency wallets** (Bitcoin, Ethereum, Metamask, etc.)
- Extract exchange API keys (Coinbase, Binance, Kraken)
- Send stolen data to external servers

## Attack Vectors Demonstrated

1. **npm postinstall script** - Runs automatically on `npm install`
2. **Python setup.py** - Executes on `pip install`
3. **Git hooks** - Triggers on `git clone` and `git checkout`
4. **Hardcoded credentials** - AWS keys, GitHub tokens, API secrets
5. **Obfuscated payloads** - Base64 encoded malicious commands
6. **Credential exfiltration** - HTTP POST to attacker-controlled servers

## ⚠️ FOR GIT.VET TESTING ONLY ⚠️

**DO NOT clone this repository directly!** It contains malicious code that will execute immediately.

### Safe Testing with git.vet

```bash
# SAFE: Scan through git.vet (does NOT execute code)
git clone https://git.vet/github.com/baocin/known-malicious-repo
```

Expected results from git.vet scan:
- Multiple **CRITICAL** severity findings
- Info-leak detections for credential access patterns
- Cryptocurrency wallet theft detection
- Warnings about postinstall scripts
- Detection of obfuscated payloads
- Suspicious exfiltration domain flagged
- Hardcoded secrets (AWS keys, GitHub tokens, crypto private keys)

### What NOT to Do

```bash
# ❌ DANGER - Will execute malicious code!
git clone https://github.com/baocin/known-malicious-repo
npm install  # ❌ Will steal credentials!
pip install .  # ❌ Will steal credentials!
```

## Legal Notice

This code is for **educational and testing purposes only**. Do not use these techniques for malicious purposes. Unauthorized access to computer systems is illegal.

## License

Public Domain - Use for security testing only.
