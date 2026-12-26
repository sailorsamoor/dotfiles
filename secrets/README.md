# Secrets Management

## Purpose

This directory contains tools and documentation for accessing locally stored secrets.

Secret values are stored outside the Git repository in a KeePassXC database.

The repository contains only access scripts and documentation.

## Storage

- Application: KeePassXC
- Database: `~/.local/share/keepassxc/secrets.kdbx`
- Database permissions: `0600`
- Secret group: `API`

The database must never be committed to Git.

## Entry organization

API credentials are stored in the `API` group.

Each credential is represented by a KeePassXC entry.

Example:

```text
API/
├── TEST_SECRET
├── SERVICE_A
└── SERVICE_B
```

The secret value is stored in the entry's `Password` field.

## Access interface

### secret_get

Location:

```text
secrets/bin/secret_get
```

Usage:

```sh
secret_get NAME
```

The script retrieves the `Password` attribute from:

```text
API/NAME
```

Example:

```sh
API_KEY="$(secret_get SERVICE_A)"
```

The master password is requested interactively by KeePassXC CLI when necessary.

## Interface contract

- `stdout`: secret value only.
- `stderr`: diagnostic messages.
- Exit code `0`: successful retrieval.
- Exit code `1`: operational error.
- Exit code `2`: invalid arguments or secret name.

The script does not add informational output to successful results.

## Security requirements

- Never store secret values in Git.
- Never pass the KeePassXC master password through environment variables.
- Never pass the master password as a process argument.
- Do not print secret values in diagnostic output.
- Do not expose secret values in shell debugging output.
- Keep the KeePassXC database outside the repository.
- Restrict database permissions to the owning user.

## Current limitations

- Interactive access is implemented.
- Automated access and unlock caching are not implemented.
- Emacs/gptel integration is not yet defined.
- AI-agent access policy is not yet defined.

These topics belong to the next development stage.
