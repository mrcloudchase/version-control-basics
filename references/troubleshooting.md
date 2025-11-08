# 🔧 Git Troubleshooting Guide

Common Git problems and their solutions. Don't panic - most Git mistakes are fixable!

## 🚨 Emergency Commands

If you need to undo something quickly:

```bash
# Undo last commit (keep changes)
git reset --soft HEAD~1

# Abort current merge
git merge --abort

# Abort current rebase
git rebase --abort

# Discard all local changes (CAREFUL!)
git reset --hard HEAD

# Recover lost commits
git reflog
git checkout <lost-commit-hash>
```

## Common Issues & Solutions

### 1. 📝 Commit Problems

#### Problem: Committed to Wrong Branch

```bash
# If you haven't pushed yet:

# 1. Undo the commit (keep changes)
git reset --soft HEAD~1

# 2. Stash the changes
git stash

# 3. Switch to correct branch
git checkout correct-branch

# 4. Apply and commit
git stash pop
git add .
git commit -m "Your message"
```

#### Problem: Wrong Commit Message

```bash
# For the last commit:
git commit --amend -m "Correct message"

# For older commits (interactive rebase):
git rebase -i HEAD~3  # Change 3 to number of commits back
# Mark the commit as 'reword'
```

#### Problem: Forgot to Add Files to Last Commit

```bash
# Add the forgotten files
git add forgotten-file.txt

# Amend the last commit
git commit --amend --no-edit
```

#### Problem: Committed Sensitive Data (passwords, keys)

```bash
# If not pushed to remote yet:
git reset --soft HEAD~1
# Remove sensitive data
git add .
git commit -m "Safe commit"

# If already pushed (requires force push):
# Use git filter-branch or BFG Repo-Cleaner
# Consider the data compromised and change passwords/keys!
```

### 2. 🔀 Merge & Conflict Issues

#### Problem: Merge Conflicts

```bash
# 1. See conflicted files
git status

# 2. Open each file and resolve conflicts
# Look for <<<<<<< ======= >>>>>>> markers

# 3. After fixing, stage the files
git add resolved-file.txt

# 4. Continue merge
git commit
# Or: git merge --continue
```

#### Problem: Want to Cancel a Merge

```bash
# If conflicts haven't been resolved:
git merge --abort

# If merge is complete but not pushed:
git reset --hard HEAD~1
```

#### Problem: Merged Wrong Branch

```bash
# Undo the merge commit
git reset --hard HEAD~1

# Or revert the merge (safer for shared branches)
git revert -m 1 HEAD
```

### 3. 🌿 Branch Issues

#### Problem: Can't Delete Branch

```bash
# Error: Cannot delete branch 'feature' checked out
git checkout main
git branch -d feature

# Error: Not fully merged
git branch -D feature  # Force delete
```

#### Problem: Lost Track of Branches

```bash
# See all branches with last commit info
git branch -vv

# Clean up old remote branches
git remote prune origin

# Delete all merged branches
git branch --merged | grep -v "\*\|main" | xargs -n 1 git branch -d
```

#### Problem: Detached HEAD State

```bash
# You see: "You are in 'detached HEAD' state"

# Option 1: Create a new branch here
git checkout -b new-branch-name

# Option 2: Return to previous branch
git checkout -

# Option 3: Return to main
git checkout main
```

### 4. 📡 Remote Repository Issues

#### Problem: Push Rejected

```bash
# Error: Updates were rejected because the remote contains work

# Option 1: Pull first, then push
git pull origin main
# Resolve any conflicts
git push origin main

# Option 2: Rebase your changes
git pull --rebase origin main
git push origin main

# Option 3: Force push (ONLY if you're sure!)
git push --force-with-lease origin main
```

#### Problem: Wrong Remote URL

```bash
# Check current remotes
git remote -v

# Change remote URL
git remote set-url origin https://github.com/correct/repo.git

# Or remove and re-add
git remote remove origin
git remote add origin https://github.com/correct/repo.git
```

#### Problem: Authentication Failed

```bash
# For HTTPS:
# GitHub now requires personal access tokens instead of passwords
# Create one at: GitHub Settings > Developer settings > Personal access tokens

# For SSH:
# Check if SSH key is added
ssh -T git@github.com

# Generate new SSH key if needed
ssh-keygen -t ed25519 -C "your.email@example.com"
# Add to GitHub: Settings > SSH and GPG keys
```

### 5. 🗂️ File & Staging Issues

#### Problem: Accidentally Deleted File

```bash
# If not committed:
git checkout HEAD -- deleted-file.txt

# If committed:
git log -- deleted-file.txt  # Find when it existed
git checkout <commit-hash> -- deleted-file.txt
```

#### Problem: Want to Unstage Files

```bash
# Unstage specific file
git reset HEAD file.txt
# Or modern way:
git restore --staged file.txt

# Unstage everything
git reset HEAD
```

#### Problem: Discard Local Changes

```bash
# Discard changes to specific file
git checkout -- file.txt
# Or modern way:
git restore file.txt

# Discard all changes
git checkout -- .
# Or: git restore .
```

### 6. 📚 History Issues

#### Problem: Need to Find Lost Commit

```bash
# Use reflog to see all HEAD movements
git reflog

# Find your commit and checkout
git checkout <commit-hash>

# Or create branch from it
git checkout -b recovered-branch <commit-hash>
```

#### Problem: Want to Undo Multiple Commits

```bash
# Soft reset (keep all changes)
git reset --soft HEAD~3

# Mixed reset (unstage changes)
git reset HEAD~3

# Hard reset (discard all changes) - CAREFUL!
git reset --hard HEAD~3
```

#### Problem: Need to Remove File from All History

```bash
# Using filter-branch (older method)
git filter-branch --tree-filter 'rm -f passwords.txt' HEAD

# Using BFG Repo-Cleaner (easier, faster)
# Download BFG, then:
java -jar bfg.jar --delete-files passwords.txt
git reflog expire --expire=now --all && git gc --prune=now --aggressive
```

### 7. 💾 Stash Issues

#### Problem: Lost Stash

```bash
# List all stashes including dropped ones
git fsck --unreachable | grep commit | cut -d" " -f3 | xargs git log --merges --no-walk --grep=WIP

# Or check reflog
git reflog show stash
```

#### Problem: Stash Conflicts

```bash
# Apply stash failed due to conflicts

# Option 1: Reset and try again
git reset --hard
git stash pop

# Option 2: Apply without index
git stash apply --index
```

### 8. 🏷️ Tag Issues

#### Problem: Wrong Tag

```bash
# Delete local tag
git tag -d wrong-tag

# Delete remote tag
git push origin :refs/tags/wrong-tag

# Create correct tag
git tag correct-tag
git push origin correct-tag
```

## Performance Issues

### Problem: Git Commands Are Slow

```bash
# Garbage collection
git gc

# Aggressive cleanup
git gc --aggressive --prune=now

# Check repository size
git count-objects -vH

# Remove large files from history (use BFG Repo-Cleaner)
```

### Problem: Large Repository

```bash
# Clone with limited history
git clone --depth 1 <url>

# Fetch more history later
git fetch --unshallow

# Use Git LFS for large files
git lfs track "*.psd"
git add .gitattributes
```

## Prevention Tips

### 1. Always Check Before Acting

```bash
# Before committing
git status
git diff --staged

# Before pushing
git log origin/main..HEAD

# Before merging
git log main..feature-branch
```

### 2. Use Aliases for Safety

```bash
# Add to ~/.gitconfig
[alias]
    # Safe force push
    pushf = push --force-with-lease
    
    # Undo last commit
    undo = reset --soft HEAD~1
    
    # Amend without edit
    amend = commit --amend --no-edit
```

### 3. Configure Git for Safety

```bash
# Prevent accidental force push to main
git config --global receive.denyNonFastForwards true

# Always use rebase when pulling
git config --global pull.rebase true

# Better diff algorithm
git config --global diff.algorithm histogram
```

## Still Stuck?

### Resources for Help

1. **Git Documentation**: `git help <command>`
2. **Pro Git Book**: https://git-scm.com/book
3. **GitHub Guides**: https://guides.github.com
4. **Stack Overflow**: Search or ask with [git] tag
5. **Oh Shit, Git!?!**: https://ohshitgit.com

### Before Asking for Help

Provide:
- Exact error message
- Output of `git status`
- Output of `git log --oneline -5`
- What you were trying to do
- What commands you ran

### Remember

- **Almost everything in Git is recoverable** (within 90 days)
- **Commits are never really deleted**, just unreachable
- **The reflog is your safety net**
- **When in doubt, make a backup branch**

```bash
# Quick backup before trying something risky
git branch backup-before-experiment
```

---

💡 **Golden Rule**: If you're unsure about a command, test it in a copy of your repository first!
