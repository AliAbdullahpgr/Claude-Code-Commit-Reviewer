# Contributing to Claude Code Review Tool

Thank you for your interest in contributing! This document provides guidelines for contributing to this project.

## How to Contribute

### Reporting Bugs

If you find a bug, please open an issue with:
- Clear description of the problem
- Steps to reproduce
- Expected vs actual behavior
- Your environment (OS, bash version, Claude CLI version)
- Example git diff or commit that triggers the issue (if applicable)

### Suggesting Features

Feature requests are welcome! Please:
- Check if the feature has already been requested
- Explain the use case clearly
- Describe the expected behavior
- Consider if it fits the "simple, lightweight CLI tool" philosophy

### Pull Requests

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes**
   - Follow the existing code style
   - Test your changes thoroughly
   - Update documentation if needed

4. **Test your changes**
   ```bash
   # Test basic functionality
   ./review_claude_code --help
   ./review_claude_code --dry-run

   # Test in a real repo
   cd /path/to/test/repo
   /path/to/review_claude_code
   ```

5. **Commit with clear messages**
   ```bash
   git commit -m "Add: support for --format=json output"
   ```

6. **Push and create a PR**
   ```bash
   git push origin feature/your-feature-name
   ```

## Development Guidelines

### Code Style

- Use `set -euo pipefail` for safety
- Add comments for complex logic
- Use meaningful variable names
- Follow existing function naming patterns
- Keep functions focused and single-purpose

### Error Handling

- Validate all inputs
- Provide helpful error messages
- Use `error()` function for failures
- Use `warn()` for non-fatal issues
- Always suggest next steps in error messages

### User Experience

- Send status messages to stderr (`>&2`)
- Send actual output to stdout
- Use colors sparingly (red for errors, yellow for warnings)
- Make `--quiet` mode truly quiet
- Provide progress indicators for slow operations

### Testing

Before submitting a PR, test:
- ✓ `--help` displays correctly
- ✓ Error cases (not in git repo, no commits, etc.)
- ✓ `--staged` with staged and unstaged changes
- ✓ `--dry-run` shows diff without calling Claude
- ✓ Custom commit ranges
- ✓ Large diffs trigger warnings
- ✓ Config file loading works

### Documentation

Update docs if your change:
- Adds a new flag or option
- Changes behavior
- Adds a new config option
- Fixes a common issue

## Project Philosophy

This tool should remain:
- **Simple**: A single bash script, no complex dependencies
- **Fast**: Quick feedback loop, minimal overhead
- **Focused**: Code review only, not a full CI/CD pipeline
- **Transparent**: Clear about what it does and doesn't do
- **Configurable**: Adaptable to different workflows

## Questions?

Open an issue with your question, or reach out to the maintainers.

Thank you for contributing! 🎉
