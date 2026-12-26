# Quick Start Guide

Get up and running with Claude Code Review Tool in 5 minutes.

## Prerequisites

1. **Git repository** with at least 2 commits
2. **Claude Code CLI** installed and authenticated

### Install Claude CLI (if needed)

```bash
# Check if already installed
which claude

# If not found, install Claude Code:
# https://code.claude.com/docs/en/setup
# curl -fsSL https://claude.ai/install.sh | bash

# After installing, authenticate:
claude auth login
```

## Installation

### Option 1: Automated Install (Recommended)

```bash
# Clone the repo
git clone https://github.com/AliAbdullahpgr/Claude-Code-Commit-Reviewer.git
cd Claude-Code-Commit-Reviewer

# Run installer
./install.sh

# Test it works
review_claude_code --version
```

### Option 2: Manual Install

```bash
chmod +x review_claude_code
sudo mv review_claude_code /usr/local/bin/
```

## First Review

Navigate to any git repository and run:

```bash
cd /path/to/your/project
review_claude_code
```

That's it! You'll get a review of your last commit.

## Common Workflows

### Before Committing

```bash
git add .
review_claude_code --staged
# Review the feedback
git commit -m "Your message"
```

### Before Pushing

```bash
review_claude_code
# Review the feedback
git push
```

### Review a Feature Branch

```bash
# Compare your branch against main
review_claude_code main
```

## Configuration (Optional)

Create `.reviewrc` in your project root:

```bash
cat > .reviewrc << 'EOF'
CUSTOM_RULES="Focus on TypeScript types and React hooks"
SKIP_PATTERNS="*.lock|dist/*|build/*"
MAX_DIFF_SIZE=150000
EOF
```

Now reviews will use these custom rules.

## Tips

1. **Start small** - Review single commits first, not huge ranges
2. **Use --staged** - Catch issues before committing
3. **Dry run first** - Use `--dry-run` to see what will be reviewed
4. **Exclude generated files** - Configure `SKIP_PATTERNS` for your stack
5. **Treat as guidance** - Reviews are suggestions, not requirements

## Troubleshooting

### "Error: Not a git repository"
```bash
git init
git add .
git commit -m "Initial commit"
# Make another commit, then try again
```

### "Error: Claude CLI not found"
```bash
# Install Claude CLI first
# Then authenticate:
claude auth login
```

### "Error: Need at least 2 commits"
```bash
# Make another commit first
git commit --allow-empty -m "Test commit"
```

## Next Steps

- Read the full [README.md](README.md) for all features
- Set up a [git hook](hooks/pre-push.example) for automatic reviews
- Customize your [.reviewrc](.reviewrc.example) configuration
- Check out [CONTRIBUTING.md](CONTRIBUTING.md) to contribute

## Getting Help

```bash
review_claude_code --help
```

Questions? Open an issue on GitHub.

Happy reviewing! 🚀
