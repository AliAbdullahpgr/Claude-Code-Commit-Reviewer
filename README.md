# Claude Code Review Tool

A production-ready CLI tool that uses **Claude Code** to review your Git changes with **structured, actionable code review feedback**.

Think of it as a **second pair of senior eyes** before you push or open a PR.

```bash
review_claude_code              # Review last commit
review_claude_code --staged     # Review before committing
review_claude_code main         # Compare against main branch
```

---

## ✨ What it does

The tool:

1. Gets a git diff (last commit, staged changes, or custom range)
2. Sends it to Claude Code with a senior engineer reviewer prompt
3. Returns structured feedback covering:
   * 🚨 **High-risk issues** - bugs, security, crashes
   * ⚠️ **Improvements** - robustness, clarity, maintainability
   * 🎨 **Style & consistency** - formatting, naming, conventions
   * ✅ **What looks good** - solid practices worth keeping

**Features:**
- ✓ Review any commit range or staged changes
- ✓ Excludes generated files (lockfiles, build artifacts)
- ✓ Configurable per-project rules
- ✓ Large diff warnings
- ✓ Dry-run mode
- ✓ Security warnings for sensitive data

No CI. No SaaS. No PR required. Just fast, local feedback.

---

## 🧠 Why this exists

Human reviews are expensive and asynchronous.
This script helps you:

* Catch obvious mistakes early
* Improve consistency and best-practice adherence
* Sanity-check changes before pushing
* Train your own review instincts over time

It **does not replace human code review** — it raises the baseline.

---

## 📦 Requirements

* Git repository with **at least 2 commits**
* **Claude Code CLI** installed and authenticated
* Bash (Linux / macOS / WSL)

Verify Claude is available:

```bash
which claude
```

---

## 🚀 Installation

### Quick Install (Recommended)

```bash
# Clone or download this repo
git clone https://github.com/yourusername/reviewer.git
cd reviewer

# Run installer
./install.sh
```

The installer will:
- Copy the script to your PATH (`/usr/local/bin` or `~/.local/bin`)
- Make it executable
- Optionally create a `.reviewrc` config file

### Manual Install

```bash
# Make executable
chmod +x review_claude_code

# Move to PATH
sudo mv review_claude_code /usr/local/bin/

# Or for user-only install
mkdir -p ~/.local/bin
mv review_claude_code ~/.local/bin/
export PATH="$PATH:~/.local/bin"  # Add to ~/.bashrc or ~/.zshrc
```

### Verify Installation

```bash
review_claude_code --version
review_claude_code --help
```

---

## 🖥 Usage

### Basic Usage

```bash
# Review your last commit (HEAD~1..HEAD)
review_claude_code

# Review staged changes before committing
review_claude_code --staged

# Review specific commit
review_claude_code abc123

# Compare against a branch
review_claude_code main
review_claude_code origin/develop

# Review a range of commits
review_claude_code HEAD~5..HEAD
review_claude_code v1.0.0..v2.0.0
```

### Options

```bash
-h, --help              Show help message
-v, --version           Show version
-s, --staged            Review staged changes
-d, --dry-run           Preview diff without calling Claude
-q, --quiet             Suppress status messages
--config=FILE           Use custom config file
--format=FORMAT         Output format (text|json|markdown)
```

### Examples

```bash
# Pre-commit workflow
git add .
review_claude_code --staged
git commit -m "Your message"

# Review before pushing
review_claude_code
git push

# Check if large refactor looks good
review_claude_code --dry-run  # Preview first
review_claude_code            # Then review

# Custom config for specific project
review_claude_code --config=.review-strict.rc
```

---

## 📝 Review format

Claude is prompted to return feedback in this format:

```
## 🚨 High-risk issues
## ⚠️ Improvements
## 🎨 Style & consistency
## ✅ What looks good
```

This keeps feedback scannable and actionable.

---

## ⚠️ Important Notes

### What the Tool Can See
* ✓ The **diff** between commits
* ✗ Full codebase context
* ✗ Business logic outside the diff
* ✗ External dependencies

### Accuracy
* **Small diffs (<1000 lines):** Highly accurate, detailed feedback
* **Medium diffs (1000-5000 lines):** Good quality, may miss some context
* **Large diffs (>5000 lines):** Lower quality, consider splitting

### Treat as Guidance
* Reviews are **suggestions, not requirements**
* Use your judgment on what to apply
* Context matters - you know your codebase better

### Security Warning

**⚠️ Do NOT review commits containing:**
- API keys, tokens, credentials
- Passwords or secrets
- Sensitive business logic
- Private customer data
- Confidential information

Diffs are sent to Claude AI (Anthropic's servers). Only review code you're comfortable sharing.

---

## 🔧 Configuration

### Config File (`.reviewrc`)

Create a `.reviewrc` file in your repo root or home directory:

```bash
# Custom rules to add to the review prompt
CUSTOM_RULES="Focus on React hooks dependencies and TypeScript strict mode"

# Skip patterns (pipe-separated)
SKIP_PATTERNS="*.lock|dist/*|build/*|*.min.js|coverage/*|.next/*"

# Max diff size before warning (bytes)
MAX_DIFF_SIZE=150000
```

### Per-Project Configuration

```bash
# In your repo
cat > .reviewrc << 'EOF'
CUSTOM_RULES="Focus on Python type hints and async/await patterns"
SKIP_PATTERNS="*.lock|venv/*|__pycache__/*|*.pyc"
EOF

# Use it
review_claude_code --config=.reviewrc
```

### Environment Variables

```bash
# Override config location
export REVIEW_CONFIG_FILE="$HOME/.config/review-strict.rc"

# Override max diff size
export REVIEW_MAX_DIFF_SIZE=200000
```

---

## 🛠 Troubleshooting

### `Error: Not a git repository`
Run the command inside a git repository.

### `Error: Need at least 2 commits`
The repo needs at least 2 commits to compare. Make another commit first.

### `Error: Claude CLI not found`
Install Claude Code CLI from: https://claude.ai/download

Then authenticate:
```bash
claude auth
```

### `Error: Claude CLI failed`
Check:
1. Authentication: `claude auth`
2. Network connection
3. API rate limits (wait a few minutes)

### `bash\r: No such file or directory`
Windows line endings issue. Fix with:
```bash
dos2unix /usr/local/bin/review_claude_code
```

### Large diffs take forever
Split into smaller commits or review specific files:
```bash
git diff HEAD~1..HEAD -- src/specific-file.js | review_claude_code
```

### Reviews are too strict/lenient
Adjust the prompt in the script or add custom rules in `.reviewrc`

---

## 🎯 Advanced Usage

### Git Hooks Integration

Run reviews automatically before pushing:

```bash
# Copy the example hook
cp hooks/pre-push.example .git/hooks/pre-push
chmod +x .git/hooks/pre-push
```

Now reviews run automatically before `git push`. You can bypass with:
```bash
git push --no-verify
```

### Workflow Examples

**Pre-commit review:**
```bash
git add .
review_claude_code --staged  # Review before committing
# Fix any issues
git commit -m "Your message"
```

**Feature branch review:**
```bash
# Review all changes vs main branch
review_claude_code main

# Review just your last 3 commits
review_claude_code HEAD~3..HEAD
```

**Integration with CI/CD:**
```bash
# In your CI pipeline
review_claude_code --format=json > review.json
# Parse review.json for "High-risk issues" and fail build if found
```

### Example Output

```markdown
## 🚨 High-risk issues

1. **src/auth.js:42** - SQL injection vulnerability in user login query
   Use parameterized queries instead of string concatenation

2. **src/api.js:128** - Unhandled promise rejection
   Add .catch() or try/catch block for async operation

## ⚠️ Improvements

1. **src/utils.js:67** - Missing input validation
   Consider validating email format before processing

2. **src/cache.js:34** - Race condition possible
   Use locks or atomic operations for concurrent access

## 🎨 Style & consistency

1. **src/components/Header.tsx:12** - Inconsistent naming
   Use camelCase for function names (getUserData vs get_user_info)

## ✅ What looks good

- Excellent error handling in the payment processing module
- Good use of TypeScript strict mode
- Well-structured test coverage
```

---

## 📂 Project Structure

```
reviewer/
├── review_claude_code        # Main script
├── install.sh                # Installation script
├── README.md                 # This file
├── CONTRIBUTING.md           # Contribution guidelines
├── .reviewrc.example         # Example configuration
└── hooks/
    └── pre-push.example      # Git hook template
```

---

## 🤝 Contributing

Contributions welcome! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

Ideas for contributions:
- Review caching to avoid re-reviewing same commits
- JSON/SARIF output for CI integration
- Plugin system for language-specific rules
- Review history tracking
- Interactive fix mode

---

## 📜 License

MIT — use it, modify it, ship it.

---

## 🙏 Acknowledgments

Built with [Claude Code](https://claude.ai/code) by Anthropic.

#   C l a u d e - C o d e - C o m m i t - R e v i e w e r  
 