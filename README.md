<div align="center">

# Claude Code Commit Reviewer

<br/>

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)](LICENSE)
[![Shell Script](https://img.shields.io/badge/Shell_Script-121011?style=flat-square&logo=gnu-bash&logoColor=white)](https://www.gnu.org/software/bash/)
[![Claude Code](https://img.shields.io/badge/Claude_Code-D97757?style=flat-square&logo=anthropic&logoColor=white)](https://code.claude.com/docs/en/setup)
[![Git](https://img.shields.io/badge/Git-F05032?style=flat-square&logo=git&logoColor=white)](https://git-scm.com/)
[![Version](https://img.shields.io/badge/version-2.0.0-blue?style=flat-square)](CHANGELOG.md)
[![GitHub stars](https://img.shields.io/github/stars/AliAbdullahpgr/Claude-Code-Commit-Reviewer?style=flat-square&logo=github)](https://github.com/AliAbdullahpgr/Claude-Code-Commit-Reviewer/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/AliAbdullahpgr/Claude-Code-Commit-Reviewer?style=flat-square&logo=github)](https://github.com/AliAbdullahpgr/Claude-Code-Commit-Reviewer/network/members)

<br/>

**Review the last commit, staged changes, or any Git range with Claude Code before you push.**

A local Bash CLI that collects a diff, sends it to Claude Code, and prints structured review notes.

<br/>

[Overview](#overview) &nbsp;•&nbsp; [Screenshots](#screenshots) &nbsp;•&nbsp; [Features](#features) &nbsp;•&nbsp; [Requirements](#requirements) &nbsp;•&nbsp; [Quick Start](#quick-start) &nbsp;•&nbsp; [Repository Layout](#repository-layout)

</div>

---

## Overview

Claude Code Commit Reviewer is a single-script command-line tool for local Git repositories. It reads a diff from the last commit, the index, a branch, a commit, or a commit range, then asks Claude Code for a senior-engineer review.

The review is grouped into four sections:

- **High-risk issues** — bugs, crashes, security problems, or data corruption
- **Improvements** — robustness, clarity, and maintainability
- **Style & consistency** — naming, formatting, and conventions
- **What looks good** — practices worth keeping

The tool runs on your machine. There is no hosted service and no pull request required. Use it as a fast check before you commit or push. It raises the baseline for review; it does not replace a human reviewer.

Default last-commit review compares `HEAD~1..HEAD`. Staged review uses `git diff --cached`. A bare branch or commit name such as `main` compares `main..HEAD`. A range such as `HEAD~3..HEAD` is passed through to `git diff`.

## Screenshots

These images were captured from a real terminal session of `review_claude_code` v2.0.0.

### Help and usage

![CLI help and usage for review_claude_code](docs/screenshots/cli-help.png)

### Flags in a staged dry run

`--version` prints the installed version. `--staged --dry-run` previews the index diff and skips the Claude Code call.

![Version flag and staged dry-run of a password-reset change](docs/screenshots/cli-flags.png)

### Last-commit dry run

`--dry-run` shows the exact diff that would be sent for review. The sample commit replaces a parameterized query with string interpolation and compares a password hash to the raw password.

![Dry-run preview of the last commit diff](docs/screenshots/cli-dry-run.png)

## Features

### Review targets

- **Last commit**: `review_claude_code` reviews `HEAD~1..HEAD`
- **Staged changes**: `--staged` / `-s` reviews the index before you commit
- **Branch or commit**: a single ref such as `main` or `abc123` reviews `ref..HEAD`
- **Commit range**: values that contain `..`, such as `HEAD~3..HEAD`, are passed to `git diff`

### Review workflow

- **Structured prompt**: Claude Code is asked for high-risk issues, improvements, style notes, and strengths
- **Dry run**: `--dry-run` / `-d` prints the diff and byte count without calling Claude Code
- **Quiet mode**: `--quiet` / `-q` hides status lines and leaves the review on stdout
- **Large-diff warning**: diffs larger than `MAX_DIFF_SIZE` (default `100000` bytes) print a warning and, in an interactive terminal, ask before continuing

### Configuration and filtering

- **`.reviewrc` support**: load `CUSTOM_RULES`, `SKIP_PATTERNS`, and `MAX_DIFF_SIZE` from the current directory, `~/.reviewrc`, `--config=FILE`, or `REVIEW_CONFIG_FILE`
- **Generated-file exclusions**: lockfiles, minified assets, `dist/`, `build/`, and `coverage/` are skipped by default
- **Custom rules**: `CUSTOM_RULES` is appended to the review prompt as an extra focus area

### Safety and packaging

- **Environment checks**: confirms the current directory is a Git repository and that `claude` is on `PATH`
- **Installer**: `install.sh` copies the script to `/usr/local/bin`, `~/.local/bin`, or `~/bin`
- **Git hook template**: `hooks/pre-push.example` runs a quiet review before `git push`
- **Security reminder**: help text warns that diffs are sent to Claude

`--no-cache` is accepted and currently does nothing. `--format=FORMAT` is accepted and currently ignored; output is the text returned by Claude Code.

## Requirements

| | Requirement |
| --- | --- |
| **Shell** | Bash on Linux, macOS, or WSL |
| **Git** | A Git repository; last-commit review needs at least 2 commits |
| **Claude Code** | `claude` on `PATH`, installed and authenticated |
| **Network** | Required for the Claude Code review call |
| **Optional** | Write access to `/usr/local/bin`, or a user bin directory on `PATH` |

Install Claude Code with the official installer, then sign in:

```bash
curl -fsSL https://claude.ai/install.sh | bash
claude auth login
claude --version
```

Confirm the CLI is available:

```bash
which claude
which git
bash --version
```

## Quick Start

### Quick Installation

```bash
git clone https://github.com/AliAbdullahpgr/Claude-Code-Commit-Reviewer.git
cd Claude-Code-Commit-Reviewer
chmod +x install.sh review_claude_code
./install.sh
```

The installer:

- copies `review_claude_code` to `/usr/local/bin` when that directory is writable
- otherwise uses `~/.local/bin` when it exists and is writable, or `~/bin`
- marks the installed script executable
- optionally writes a sample `~/.reviewrc`

If the install directory is not on `PATH`, add it in `~/.bashrc` or `~/.zshrc`:

```bash
export PATH="$PATH:$HOME/.local/bin"
```

Manual install:

```bash
chmod +x review_claude_code
sudo mv review_claude_code /usr/local/bin/

# User-only install
mkdir -p ~/.local/bin
mv review_claude_code ~/.local/bin/
export PATH="$PATH:$HOME/.local/bin"
```

Verify the install:

```bash
review_claude_code --version
review_claude_code --help
```

### Usage

Run these commands inside the Git repository you want to review:

```bash
# Review the last commit (HEAD~1..HEAD)
review_claude_code

# Review staged changes before committing
git add .
review_claude_code --staged

# Compare the current branch against main
review_claude_code main

# Review a specific commit against HEAD
review_claude_code abc123

# Review a range
review_claude_code HEAD~3..HEAD

# Preview the diff without calling Claude Code
review_claude_code --dry-run
review_claude_code --staged --dry-run
```

### Options

| Flag | Description |
| --- | --- |
| `-h`, `--help` | Show help and exit |
| `-v`, `--version` | Show version and exit |
| `-s`, `--staged` | Review staged changes instead of the last commit |
| `-d`, `--dry-run` | Print the diff without calling Claude Code |
| `-q`, `--quiet` | Hide status messages; print the review only |
| `--no-cache` | Accepted placeholder; caching is not implemented |
| `--config=FILE` | Load settings from `FILE` |
| `--format=FORMAT` | Accepted for compatibility; output remains text |

`--config` and `--format` require the `--flag=value` form. A space-separated value is treated as a commit range.

### Pre-commit and pre-push workflow

```bash
git add .
review_claude_code --staged --dry-run
review_claude_code --staged
git commit -m "Describe the change"

review_claude_code
git push
```

Install the example pre-push hook from the repository root of the project you want to guard:

```bash
cp /path/to/Claude-Code-Commit-Reviewer/hooks/pre-push.example .git/hooks/pre-push
chmod +x .git/hooks/pre-push
```

The hook reviews the commits about to be pushed. Bypass it with `git push --no-verify`.

## Configuration

Create `.reviewrc` in the repository root, or `~/.reviewrc` for a user default. You can also copy the template:

```bash
cp .reviewrc.example .reviewrc
```

Example:

```bash
# Extra focus areas appended to the review prompt
CUSTOM_RULES="Focus on SQL injection, password handling, and error paths"

# Pipe-separated git exclude patterns
SKIP_PATTERNS="*.lock|package-lock.json|yarn.lock|pnpm-lock.yaml|*.min.js|*.min.css|dist/*|build/*|coverage/*"

# Warn when the diff is larger than this many bytes
MAX_DIFF_SIZE=100000
```

Load order:

1. `--config=FILE` if provided
2. otherwise `REVIEW_CONFIG_FILE` if set
3. otherwise `./.reviewrc`
4. otherwise `~/.reviewrc`

Environment overrides:

```bash
export REVIEW_CONFIG_FILE="$HOME/.config/review-strict.rc"
export REVIEW_MAX_DIFF_SIZE=200000
```

`REVIEW_MAX_DIFF_SIZE` sets the default before `.reviewrc` is loaded. A `MAX_DIFF_SIZE` value in the config file replaces that default.

## Review format

Claude Code is prompted to return:

```markdown
## 🚨 High-risk issues
## ⚠️ Improvements
## 🎨 Style & consistency
## ✅ What looks good
```

The model sees the selected diff, plus any `CUSTOM_RULES`. It does not receive the rest of the repository unless that content appears in the diff.

Keep diffs small. The script warns above 100 KB by default. Split large refactors into smaller commits or review staged slices with `--staged`.

Diffs are sent to Claude Code. Do not review changes that contain API keys, tokens, passwords, customer data, or other confidential material.

## Troubleshooting

### `Error: Not a git repository`

Run the command inside a Git working tree.

### `Error: Need at least 2 commits to review`

Last-commit review needs `HEAD~1`. Make another commit, or use `--staged` to review the index.

### `Error: Claude CLI not found`

Install Claude Code and confirm `claude` is on `PATH`. See [Claude Code setup](https://code.claude.com/docs/en/setup).

### `Error: Claude CLI failed`

Check authentication, network access, and rate limits:

```bash
claude auth status
claude auth login
```

### Empty review / `No staged changes found`

`--staged` only sees the index. Stage files with `git add` first. For committed work, run `review_claude_code` with no arguments or pass a range.

### `fatal: bad revision`

Pass a ref that exists in the current repository. `review_claude_code main` requires a local `main` branch.

### Windows line endings

If Bash reports `bash\r: No such file or directory`, convert the script:

```bash
dos2unix "$(command -v review_claude_code)"
```

## Repository Layout

```text
Claude-Code-Commit-Reviewer/
├── docs/
│   └── screenshots/          # Terminal captures used in this README
│       ├── cli-help.png
│       ├── cli-flags.png
│       └── cli-dry-run.png
├── hooks/
│   └── pre-push.example      # Optional pre-push review hook
├── .gitignore
├── .reviewrc.example         # Sample CUSTOM_RULES / SKIP_PATTERNS / MAX_DIFF_SIZE
├── CHANGELOG.md
├── CONTRIBUTING.md
├── IMPROVEMENTS.md           # Notes from the v1 to v2 rewrite
├── LICENSE
├── QUICKSTART.md
├── README.md
├── install.sh                # Copies review_claude_code onto PATH
└── review_claude_code        # Main CLI
```

## Core Components

- [`review_claude_code`](review_claude_code) — parses flags, builds the Git diff, loads `.reviewrc`, and calls `claude -p` with the review prompt
- [`install.sh`](install.sh) — installs the CLI and can write `~/.reviewrc`
- [`.reviewrc.example`](.reviewrc.example) — documented config keys and language-specific examples
- [`hooks/pre-push.example`](hooks/pre-push.example) — runs `review_claude_code "$RANGE" --quiet` before a push
- [`QUICKSTART.md`](QUICKSTART.md) — short install and first-review path
- [`CONTRIBUTING.md`](CONTRIBUTING.md) — bug reports, pull requests, and script style
- [`CHANGELOG.md`](CHANGELOG.md) — release notes for v1.0.0 and v2.0.0

## Contributing

Contributions are welcome. See [CONTRIBUTING.md](CONTRIBUTING.md).

Useful ways to help:

- report bugs with the command, Git state, and Claude Code version
- tighten error messages or config handling
- improve the installer, hook template, or documentation
- send a focused pull request with a clear test of `--help`, `--dry-run`, and `--staged`

Keep the tool a small Bash CLI: Git plus Claude Code, with no extra runtime.

## License

This project is licensed under the MIT License. See [`LICENSE`](LICENSE).

## Acknowledgments

- [Claude Code](https://code.claude.com/docs/en/setup) for the local review CLI
- Git for the diff and revision model this tool wraps

---

<div align="center">

**Maintained by [AliAbdullahpgr](https://github.com/AliAbdullahpgr)**

</div>
