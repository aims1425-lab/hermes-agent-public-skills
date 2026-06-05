# Hermes Agent Public Skills

A small public skill pack for Hermes Agent operators who want safer, more repeatable agent workflows.

This repository intentionally contains **public-safe skills only**. It does not include private client data, business prompts, legal-project material, personal memories, API keys, bot tokens, server IPs, or production credentials.

## Included skills

| Skill | Purpose |
|---|---|
| `oss-grant-readiness` | Prepare a public repository for OSS support programs without overclaiming adoption. |
| `repo-sanitization` | Clean a repository before public release. |
| `playwright-webapp-qa` | Run browser-based QA for web apps with screenshots, console checks, and user-flow validation. |
| `hermes-deploy-ops` | Operate self-hosted Hermes deployments with verification and rollback discipline. |
| `agent-secret-hygiene` | Prevent API key, token, and credential leakage in agent workflows. |

## Install manually

Copy the desired skill directory into your Hermes skills folder:

```bash
mkdir -p ~/.hermes/skills
cp -R skills/oss-grant-readiness ~/.hermes/skills/
```

Then load it in Hermes by name when relevant.

## Validate

```bash
make validate
```

## Safety boundary

This repo is a public example library. It is not a backup of a private Hermes profile. Private skills should stay private unless they are separately reviewed and sanitized.

## License

MIT
