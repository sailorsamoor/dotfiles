# Secrets Management

## Purpose

Provide a unified, secure interface for accessing API keys and other secrets across managed systems.

The implementation must support interactive shell usage, applications, Emacs/gptel and automated AI agents without storing secret values in Git or dotfiles.

## Architecture

The system is divided into three layers:

```text
              Vault
           KeePassXC
                |
                v
          Machine Store
       OS-specific backend
                |
                v
             Runtime
        secret_get NAME
                |
                v
       Application / Agent
```

### 1. Vault

KeePassXC is the master encrypted secret store.

Responsibilities:
- Store secret values.
- Protect access with a master password.
- Organize entries by service and purpose.
- Support encrypted backup and synchronization.

The KeePassXC database is local or synchronized separately. It must never be stored in this repository.

### 2. Machine Store

The machine-specific backend provides access to the Vault.

Backend implementations are OS-dependent:

- FreeBSD: KeePassXC CLI.
- Linux: planned.
- Windows: planned.

Each machine maintains its own local configuration and access policy.

### 3. Runtime

The runtime provides a unified interface:

```sh
secret_get NAME
```

The caller receives the requested secret through standard output.

The runtime must:
- Retrieve only explicitly requested secrets.
- Avoid exporting all secrets into the shell environment.
- Never expose secret values in command-line arguments.
- Avoid unnecessary temporary files.
- Send diagnostic messages to standard error.
- Return meaningful exit codes.

Applications should receive only the secrets they actually need.

## Repository structure

```text
secrets/
├── README.md
├── bin/
│   └── secret_get
├── zsh/
└── backends/
    ├── freebsd/
    ├── linux/
    └── windows/
```

The repository contains implementation code, documentation and configuration templates only.

It must not contain:
- KeePassXC databases (`*.kdbx`).
- API keys or passwords.
- Private keys and certificates.
- Local secret files.
- Machine-specific credentials.

## KeePassXC entry organization

Entries are organized by service:

```text
API/
├── OPENAI_API_KEY
├── OPENAI_ORG_ID
├── DEEPSEEK_API_KEY
└── ANTHROPIC_API_KEY
```

Entry names correspond to the identifiers used by applications.

The initial implementation uses the `Password` attribute.

## Current implementation: FreeBSD

**Reference machine:** `r8`

Environment:
- FreeBSD 15.1.
- KeePassXC 2.7.12.
- KeePassXC CLI.
- zsh.

Vault location:

```text
~/.local/share/keepassxc/secrets.kdbx
```

Permissions:
- Vault directory: `700`.
- Database file: `600`.

Runtime implementation:

```text
secrets/bin/secret_get
```

Current interface:

```sh
secret_get TEST_SECRET
```

The implementation:
- Validates the requested entry name.
- Checks database accessibility.
- Checks availability of `keepassxc-cli`.
- Reads `API/NAME` from the KeePassXC database.
- Returns the `Password` attribute through stdout.

The master password is requested interactively by KeePassXC CLI.

### Verified functionality

On `r8`:
- Database creation and unlocking.
- Entry creation in the `API` group.
- Protected password retrieval.
- Runtime invocation from zsh.
- Exit status verification.
- Output redirection without displaying the secret.

The test entry `API/TEST_SECRET` uses a dummy value and must not be used for real authentication.

## Security requirements

1. Never commit secrets or encrypted Vault databases.
2. Never put secret values in command-line arguments.
3. Never store API keys directly in `.zshrc`, shell scripts or configuration files.
4. Never export all API keys globally.
5. Retrieve only the secret required by the current process.
6. Do not log secret values.
7. Do not expose secrets in error messages.
8. Keep local database permissions restrictive.
9. Do not automatically create Git commits during maintenance.
10. Use dummy values during development and testing.

Standard output is the secret delivery channel. Callers must handle it accordingly and avoid logging or displaying its contents.

## Runtime limitations

The current FreeBSD implementation is interactive.

It does not yet provide:
- Master-password caching.
- Non-interactive agent access.
- A local secret broker.
- Process-specific authorization policies.
- Secure secret delivery through file descriptors.
- Automatic secret rotation.

These capabilities require separate design and security review.

In particular, unattended access must not be implemented by placing the Vault master password in environment variables, scripts or process arguments.

## Implementation roadmap

### Phase 1 — FreeBSD reference implementation

- [x] Install KeePassXC.
- [x] Create local encrypted Vault.
- [x] Establish `API` entry group.
- [x] Implement `secret_get`.
- [x] Integrate runtime path with zsh.
- [x] Verify protected attribute retrieval.
- [ ] Document and review implementation.
- [ ] Test error handling and missing entries.

### Phase 2 — FreeBSD deployment

- [ ] Deploy to `six`.
- [ ] Verify independent local configuration.
- [ ] Verify Vault synchronization strategy.

### Phase 3 — Linux backend

Target: `ubuntu-fvx`.

- [ ] Investigate KeePassXC CLI integration.
- [ ] Implement Linux backend.
- [ ] Integrate with zsh.
- [ ] Investigate systemd credentials and agent access.
- [ ] Test Emacs/gptel integration.

### Phase 4 — Windows backend

Target: `TATIANA-VAIO`.

- [ ] Investigate KeePassXC CLI and Windows credential facilities.
- [ ] Implement Windows backend.
- [ ] Integrate with PowerShell.
- [ ] Test application access.

### Phase 5 — Agent runtime

- [ ] Define application and agent authorization model.
- [ ] Design local secret broker.
- [ ] Define unattended startup and unlock policy.
- [ ] Investigate file descriptor delivery.
- [ ] Define audit and revocation procedures.

## Design principle

The Vault owns secrets.

The machine backend controls local access.

The runtime delivers only explicitly requested values.

Applications and agents must never become owners of the master secret store.

