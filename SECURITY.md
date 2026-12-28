# Security Notes — sorftime-data-cli

This file documents the credential boundary, execution safety rules, and
responsible disclosure channel for the `sorftime-data-cli` skill package.

## 1. Credential handling

- Your Sorftime **Account-SK** is stored locally inside the official `sorftime-cli` profile configuration on your own machine — never committed inside this repository.
- Never paste Account-SKs, tokens, or raw authenticated headers into GitHub Issues, Discussions, or Pull Requests.
- API calls are routed strictly to the official Sorftime gateway through the installed `sorftime-cli` npm binary.

## 2. Helper scripts

- Shell helpers under `scripts/` (`call.sh`, `one.sh`, `batch.sh`, `doctor.sh`, `decode.sh`, `gen-index.sh`, `_lib.sh`) and `scripts/doctor.ps1` operate locally using explicit arguments without embedding secrets or uploading local files.
- Always validate external input files (ASIN lists, keyword lists) before batch runs and use `--dry-run` on `scripts/batch.sh` to preview requests.

## 3. Responsible disclosure

If you discover a security vulnerability, credential leak, or unsafe command-construction pattern in this repository or its helper scripts:

- Do **not** open a public issue with exploit details.
- Report it privately via GitHub Security Advisories on this repository, or see `SUPPORT.md` for maintainer contact details.
