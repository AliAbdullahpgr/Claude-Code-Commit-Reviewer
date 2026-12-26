# Changelog

All notable changes to the Claude Code Review Tool will be documented in this file.

## [Unreleased]

### Changed
- Load `.reviewrc` after command-line flags so `--config=FILE` takes effect
- Fall back to `~/.reviewrc` when no local `.reviewrc` is present
- Invoke Claude Code with `claude -p` so reviews run non-interactively
- Resolve `review_claude_code` from the installer directory instead of the current working directory

### Fixed
- `--config=FILE` was parsed after the config file had already been loaded
- `SKIP_PATTERNS=""` no longer aborts on Bash 4.3 and earlier when expanding an empty exclusion list under `set -u`

## [2.0.0] - 2026-01-24

### Added
- **Comprehensive error handling**
  - Git repository validation
  - Commit history checks
  - Claude CLI availability check
  - Graceful error messages with actionable solutions

- **New command-line options**
  - `--staged` - Review staged changes before committing
  - `--dry-run` - Preview diff without calling Claude
  - `--quiet` - Suppress status messages
  - `--help` - Show usage information
  - `--version` - Show version number
  - `--config=FILE` - Specify custom config file
  - `--format=FORMAT` - Output format (text/json/markdown) - coming soon

- **Configuration file support**
  - `.reviewrc` file for per-project or global settings
  - `CUSTOM_RULES` - Add project-specific review focus
  - `SKIP_PATTERNS` - Exclude files from review
  - `MAX_DIFF_SIZE` - Configure diff size warnings

- **Smart file exclusion**
  - Automatically skips lockfiles (package-lock.json, yarn.lock, etc.)
  - Skips build artifacts (dist/, build/, coverage/)
  - Skips minified files (*.min.js, *.min.css)
  - Configurable via `SKIP_PATTERNS`

- **Large diff handling**
  - Warns when diff exceeds 100KB (configurable)
  - Prompts for confirmation before reviewing large diffs
  - Shows diff size in KB for transparency

- **Enhanced UX**
  - Color-coded output (blue for status, red for errors, yellow for warnings)
  - Progress messages ("this may take 10-30 seconds...")
  - Status messages to stderr, review to stdout
  - Better error messages with suggested fixes

- **Flexible diff targets**
  - Review last commit: `review_claude_code`
  - Review staged changes: `review_claude_code --staged`
  - Review vs branch: `review_claude_code main`
  - Review specific commit: `review_claude_code abc123`
  - Review commit range: `review_claude_code HEAD~5..HEAD`

- **Documentation**
  - Installation script (`install.sh`)
  - Example configuration (`.reviewrc.example`)
  - Git hook template (`hooks/pre-push.example`)
  - Contributing guidelines (`CONTRIBUTING.md`)
  - Comprehensive README updates
  - Security warnings about sensitive data

- **Better error handling**
  - Catches Claude CLI failures (auth, network, rate limits)
  - Provides context-specific help for each error
  - Non-zero exit codes for errors

### Changed
- Improved from `set -e` to `set -euo pipefail` for better error catching
- Enhanced review prompt with security vulnerability checks
- Refactored into modular functions for maintainability
- Better variable naming and code organization

### Fixed
- No longer crashes when run outside git repository
- No longer crashes with only 1 commit
- Handles empty diffs gracefully
- Proper exit codes for error conditions

## [1.0.0] - 2026-01-23

### Added
- Initial release
- Basic git diff review functionality
- Claude Code integration
- Structured output format (High-risk, Improvements, Style, What looks good)
- Simple bash script implementation
- Basic README documentation
