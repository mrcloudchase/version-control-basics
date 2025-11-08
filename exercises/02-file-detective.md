# Exercise 2: File Detective 🔍

## Scenario

You've inherited a project from a colleague who left the company. You need to understand what changes were made and when. Time to put on your detective hat!

## Learning Objectives

- Investigate file history
- Understand commit details
- Track changes across time
- Find specific changes

## Setup

```bash
# Create the mystery project
mkdir mystery-project
cd mystery-project
git init

# Run this setup script to create history
cat > setup.sh << 'SCRIPT'
#!/bin/bash

# Initial commit
echo "# Project Alpha" > README.md
echo "def main():\n    print('Version 1.0')" > app.py
git add .
git commit -m "Initial project setup" --date="2024-01-01 09:00:00"

# Add configuration
echo "DEBUG = False" > config.py
echo "PORT = 8080" >> config.py
git add config.py
git commit -m "Add configuration file" --date="2024-01-05 10:30:00"

# Update app
echo "import config\n\ndef main():\n    print('Version 1.1')\n    if config.DEBUG:\n        print('Debug mode')" > app.py
git add app.py
git commit -m "Add debug mode support" --date="2024-01-10 14:00:00"

# Bug fix
sed -i '' 's/Version 1.1/Version 1.2/' app.py
echo "\ndef helper():\n    return 'Helper function'" >> app.py
git add app.py
git commit -m "Fix: Update version and add helper" --date="2024-01-15 11:00:00"

# Secret mistake
echo "API_KEY = 'super-secret-key-12345'" >> config.py
git add config.py
git commit -m "Update configuration" --date="2024-01-18 16:30:00"

# Try to fix mistake
echo "# TODO: Move sensitive data to environment variables" >> config.py
git add config.py
git commit -m "Add TODO for security improvement" --date="2024-01-20 09:15:00"

echo "Setup complete! Start investigating..."
SCRIPT

bash setup.sh
rm setup.sh
```

## Tasks

### Task 1: Initial Investigation

```bash
# How many commits are in this repository?
git log --oneline | wc -l

# What files are currently in the project?
ls -la

# View the complete timeline
git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset'
```

**Questions to answer:**
- How many commits are there?
- What's the date range of development?
- What files exist in the project?

### Task 2: Investigate Specific Files

```bash
# See the history of app.py
git log --oneline -- app.py

# See what changed in app.py over time
git log -p -- app.py

# See the history of config.py with statistics
git log --stat -- config.py
```

**Detective work**: When was debug mode added to the app?

### Task 3: Find the Security Issue

```bash
# Search commit messages for configuration changes
git log --grep="config" --oneline

# Look for when sensitive data was added
git log -p -S "API_KEY" 

# See the exact commit that introduced the problem
git log --oneline -S "super-secret"
```

**Critical finding**: Which commit introduced the API key? (Security breach!)

### Task 4: Examine Specific Commits

```bash
# Get the commit hash from Task 3 (probably 5th commit)
# Replace <commit-hash> with actual hash

# See everything about that commit
git show <commit-hash>

# See just the files changed
git show --stat <commit-hash>

# See what the file looked like after that commit
git show <commit-hash>:config.py
```

### Task 5: Time Travel Investigation

```bash
# See what config.py looked like in each commit
git show HEAD:config.py      # Current
git show HEAD~1:config.py    # 1 commit ago
git show HEAD~2:config.py    # 2 commits ago
git show HEAD~3:config.py    # 3 commits ago

# Find when each line was last changed
git blame config.py

# Annotate with commit messages
git blame -e -w config.py
```

**Question**: Who (which commit) is responsible for each line in config.py?

### Task 6: Diff Detective Work

```bash
# Compare current config.py with 3 commits ago
git diff HEAD~3 config.py

# Compare two specific commits
git diff HEAD~2 HEAD~1 

# See what changed between initial and current
git diff $(git rev-list --max-parents=0 HEAD) HEAD
```

### Task 7: Search History

```bash
# Find all commits by date
git log --after="2024-01-10" --before="2024-01-19"

# Find commits that changed specific lines
git log -L 1,5:app.py  # Lines 1-5 of app.py

# Find deleted content
git log --diff-filter=D --summary

# Find when a function was added
git log -p -S "def helper"
```

## 🎯 Bonus Challenges

### Challenge 1: Pickpocket Investigation

```bash
# Someone changed the version number multiple times. Track it!
git log -p -S "Version" --oneline

# Create a version history report
echo "Version History Report" > version-report.txt
echo "=====================" >> version-report.txt
git grep -h "Version" $(git rev-list --all) | sort -u >> version-report.txt
cat version-report.txt
```

### Challenge 2: Statistics Detective

```bash
# Get repository statistics
git shortlog -sn  # Commits per author
git log --pretty=format: --name-only | sort | uniq -c | sort -rg | head -10  # Most changed files

# Find the busiest day
git log --date=format:'%A' --pretty=format:'%ad' | sort | uniq -c | sort -rg

# Visualize commit frequency
git log --pretty=format:'%ai' | cut -d' ' -f1 | sort | uniq -c
```

### Challenge 3: Fix the Security Issue

```bash
# Remove the API key from history (dangerous but necessary)
# First, create a backup branch
git branch backup-before-cleanup

# Option 1: Revert the problematic commit
git revert <commit-hash-with-api-key>

# Option 2: Edit history (only if not pushed to remote!)
# Interactive rebase to edit the problematic commit
# git rebase -i <commit-before-api-key>
# Mark the problematic commit as 'edit'
# Remove the API_KEY line
# git add config.py
# git rebase --continue
```

## 🔍 Investigation Report Template

Fill this out based on your investigation:

```markdown
## Investigation Summary

**Project Name**: mystery-project
**Total Commits**: ___
**Date Range**: ___ to ___
**Files Modified**: ___

### Critical Findings

1. **Security Issue Found**
   - Commit: ___
   - Date: ___
   - Issue: API key exposed in config.py
   - Severity: HIGH

2. **Version History**
   - v1.0: Initial release
   - v1.1: Added debug support
   - v1.2: Added helper function

### Recommendations

1. Remove sensitive data from repository history
2. Use environment variables for secrets
3. Add .gitignore to prevent future incidents
4. Implement code review process
```

## ✅ Skills Mastered

- [ ] Used `git log` with various options
- [ ] Investigated file history with `git log -- <file>`
- [ ] Searched commits with `git log --grep`
- [ ] Found content with `git log -S`
- [ ] Used `git blame` to find line authors
- [ ] Compared versions with `git diff`
- [ ] Examined commits with `git show`
- [ ] Searched by date ranges

## 📚 Commands Learned

| Command | Purpose |
|---------|---------|
| `git log --oneline` | Compact history view |
| `git log -p` | Show patches (changes) |
| `git log --stat` | Show file statistics |
| `git log --grep="text"` | Search commit messages |
| `git log -S "text"` | Search for content |
| `git blame <file>` | Show line-by-line authors |
| `git show <commit>` | Display commit details |
| `git diff <ref1> <ref2>` | Compare versions |

---

🚀 **Next up**: [Exercise 3: Branch Manager](./03-branch-manager.md)
