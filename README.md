# Qezta `.github`

Organization-wide community health files, issue and pull request templates, reusable GitHub Actions workflows, and the public organization profile for [Qezta](https://github.com/Qezta).

## Purpose & layout

GitHub treats a repository named `.github` specially at the organization level:

- **[`profile/README.md`](profile/README.md)** is rendered as the public overview on the [Qezta GitHub organization page](https://github.com/Qezta) (along with [`profile/assets/qezta-banner.webp`](profile/assets/qezta-banner.webp) and the `github-metrics.svg` generated onto the `metrics` branch).
- **This root `README.md`** documents the `.github` repository itself—its org-wide defaults, reusable CI workflows, and Nix-based maintenance tooling.

```text
.
├── CODE_OF_CONDUCT.md          # Default org code of conduct
├── CONTRIBUTING.md             # Default org contributing guide
├── SECURITY.md                 # Default org security policy
├── TRADEMARKS.md               # Qezta name & logo trademark policy
├── LICENSE                     # HONCL-1.0 license for this repository
├── profile/                    # Public GitHub org profile (README.md + assets)
├── .github/
│   ├── ISSUE_TEMPLATE/         # Default org issue forms & config
│   ├── pull_request_template.md # Default org PR template
│   └── workflows/              # Generated GitHub Actions workflows (do not hand-edit)
├── flake.nix                   # Nix flake entry point (flake-parts + import-tree)
├── apm.yml                     # Microsoft APM manifest
├── apm.lock.yaml               # Microsoft APM lockfile
├── .apm/                       # Local APM instructions
└── flake/
    ├── actions/                # actions.nix workflow definitions
    ├── checks.nix              # git-hooks.nix (pre-commit) configuration
    ├── devshells.nix           # numtide/devshell configuration
    └── formatters.nix          # treefmt-nix formatter configuration
```

## Community health files & templates

GitHub automatically applies the community health files and templates in this repository as defaults to any Qezta repository that does not define its own.

### Community health files

| File | Purpose |
| --- | --- |
| [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md) | Default community standards and pledge for all Qezta repositories. |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | Default workflow (branching, Conventional Commits, Nix flake commands, and `Qezta/infra` routing). |
| [`SECURITY.md`](SECURITY.md) | Private vulnerability reporting instructions (`security@qezta.com` or GitHub Private Vulnerability Reporting) and scope. |
| [`TRADEMARKS.md`](TRADEMARKS.md) | Ownership and usage policy for the Qezta name and torus logo. |
| [`LICENSE`](LICENSE) | Humans-Only Non-Commercial Copyleft License, Version 1.0 (HONCL-1.0). |

### Issue & pull request templates

| Path | Purpose |
| --- | --- |
| [`.github/ISSUE_TEMPLATE/bug_report.yml`](.github/ISSUE_TEMPLATE/bug_report.yml) | Structured bug report form (`bug` label) with reproduction steps, version/commit, and environment fields. |
| [`.github/ISSUE_TEMPLATE/feature_request.yml`](.github/ISSUE_TEMPLATE/feature_request.yml) | Structured feature request form (`enhancement` label) with problem and proposal fields. |
| [`.github/ISSUE_TEMPLATE/config.yml`](.github/ISSUE_TEMPLATE/config.yml) | Disables blank issues (`blank_issues_enabled: false`) and adds a contact link to `security@qezta.com`. |
| [`.github/pull_request_template.md`](.github/pull_request_template.md) | Default PR checklist covering Conventional Commits, `nix flake check`, generated files, and secret hygiene. |

## GitHub Actions workflows

All workflows under `.github/workflows/` are generated from Nix definitions in `flake/actions/` using [`actions.nix`](https://github.com/nialov/actions.nix). Action versions are pinned by commit SHA in [`infra-nixCfg`](https://github.com/DivitMittal/infra-nixCfg)'s `lib/gha-pins.nix`.

### Reusable workflows

#### `nix-check.yml`

A reusable `workflow_call` workflow that checks out the caller repository, installs Nix, enables Magic Nix Cache, and runs a Nix command. Defined in [`flake/actions/nix-check.nix`](flake/actions/nix-check.nix).

**Inputs**

| Input | Type | Default | Description |
| --- | --- | --- | --- |
| `command` | `string` | `nix flake check -L` | Command to run after Nix is installed (passed via `env.CMD` to avoid workflow-syntax injection). |
| `runs-on` | `string` | `ubuntu-latest` | GitHub Actions runner label. |

**Usage**

Pin the workflow to a commit SHA on `main`:

```yaml
jobs:
  check:
    uses: Qezta/.github/.github/workflows/nix-check.yml@<commit-sha>
    with:
      command: nix flake check -L
      runs-on: ubuntu-latest
```

### Repository workflows

| Workflow | Source | Trigger | Purpose |
| --- | --- | --- | --- |
| [`flake-check.yml`](.github/workflows/flake-check.yml) | [`flake/actions/flake-check.nix`](flake/actions/flake-check.nix) | Push / PR to `main` touching `flake.nix`, `flake.lock`, or `flake/**`; manual dispatch | Runs `nix -vL flake check --impure --all-systems --no-build`. |
| [`flake-lock-update.yml`](.github/workflows/flake-lock-update.yml) | [`flake/actions/flake-lock-update.nix`](flake/actions/flake-lock-update.nix) | Manual dispatch | Updates `flake.lock` and opens a PR. |
| [`metrics.yml`](.github/workflows/metrics.yml) | [`flake/actions/metrics.nix`](flake/actions/metrics.nix) | Hourly cron (`0 * * * *`); manual dispatch | Generates `github-metrics.svg` via `lowlighter/metrics` and commits it to the `metrics` branch for [`profile/README.md`](profile/README.md). |

## Development (Nix)

This repository is a Nix flake built with [`flake-parts`](https://flake.parts) and [`import-tree`](https://github.com/vic/import-tree).

### Dev shell

Enter the development shell (includes `nixd`, `alejandra`, `apm`, and installs git pre-commit hooks via `git-hooks.nix`):

```sh
nix develop
```

If you use `direnv` with `nix-direnv`, [`.envrc`](.envrc) loads the flake automatically and watches `flake/`.

### Workflow generation

Never hand-edit files in `.github/workflows/`. Edit the corresponding Nix module under `flake/actions/` and regenerate:

```sh
nix run .#render-workflows
```

The `actions.nix` pre-commit hook (`flake.actions-nix.pre-commit.enable = true`) also keeps rendered workflows in sync on commit.

### Formatting & checks

```sh
nix fmt            # Format Nix (alejandra, deadnix, statix) and Markdown (mdformat) via treefmt-nix
nix flake check -L # Run flake checks including pre-commit hooks (prek)
```

> Note: `treefmt` excludes `.github/*` in [`flake/formatters.nix`](flake/formatters.nix) so autogenerated workflow YAML is not reformatted.

### AI agent context (Microsoft APM)

This repository uses [Microsoft APM](https://github.com/microsoft/apm) (`apm.yml` and `.apm/instructions/`) to manage AI agent instructions across `claude`, `codex`, and `opencode`. The `apm` CLI is included in the Nix dev shell (`nix develop`):

```sh
apm install          # Deploy local .apm/ instructions to configured targets
apm install --frozen # Verify against apm.lock.yaml in CI
```
