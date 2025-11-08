# 📋 Git Common Commands Quick Reference

## 🚀 Getting Started

### Setup & Configuration
```bash
# Set your identity
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Check configuration
git config --list
git config user.name

# Set default branch name
git config --global init.defaultBranch main
```

### Repository Creation
```bash
# Initialize new repository
git init

# Clone existing repository
git clone <url>
git clone <url> <directory-name>

# Clone specific branch
git clone -b <branch> <url>
```

## 📝 Basic Workflow

### Status & Information
```bash
# Check status
git status
git status -s  # Short format

# Show changes
git diff                    # Unstaged changes
git diff --staged          # Staged changes
git diff HEAD             # All changes since last commit
git diff <branch1> <branch2>  # Between branches
```

### Staging & Committing
```bash
# Stage files
git add <file>              # Specific file
git add .                   # All files in current directory
git add -A                  # All changes in repository
git add *.js               # All JS files
git add -p                 # Interactive staging

# Commit
git commit -m "Message"     # Commit with message
git commit -am "Message"    # Add and commit tracked files
git commit --amend         # Modify last commit
git commit --amend --no-edit  # Amend without changing message
```

## 🌳 Branching

### Branch Management
```bash
# List branches
git branch                  # Local branches
git branch -r              # Remote branches
git branch -a              # All branches
git branch -v              # Branches with last commit

# Create branch
git branch <branch-name>
git checkout -b <branch-name>  # Create and switch
git switch -c <branch-name>     # Modern create and switch

# Switch branches
git checkout <branch>
git switch <branch>         # Modern way

# Delete branch
git branch -d <branch>      # Delete merged branch
git branch -D <branch>      # Force delete

# Rename branch
git branch -m <old> <new>   # Rename any branch
git branch -m <new>         # Rename current branch
```

## 🔀 Merging

### Basic Merge Operations
```bash
# Merge branch into current
git merge <branch>

# Merge with commit message
git merge <branch> -m "Merge message"

# Abort merge
git merge --abort

# Continue after resolving conflicts
git add <resolved-files>
git merge --continue
```

## 📡 Remote Operations

### Remote Management
```bash
# List remotes
git remote -v

# Add remote
git remote add <name> <url>
git remote add origin <url>

# Remove remote
git remote remove <name>

# Rename remote
git remote rename <old> <new>

# Show remote info
git remote show origin
```

### Sync with Remote
```bash
# Fetch updates (doesn't merge)
git fetch
git fetch <remote>
git fetch --all

# Pull (fetch + merge)
git pull
git pull origin main
git pull --rebase         # Rebase instead of merge

# Push changes
git push
git push origin <branch>
git push -u origin <branch>  # Set upstream
git push --force          # Force push (DANGEROUS!)
git push --force-with-lease  # Safer force push
```

## 📜 History & Logs

### Viewing History
```bash
# Basic log
git log
git log --oneline         # Compact view
git log -n 5             # Last 5 commits
git log --graph          # Visual graph
git log --all            # All branches

# Pretty formats
git log --pretty=oneline
git log --pretty=format:"%h - %an, %ar : %s"

# Filter logs
git log --author="Name"
git log --since="2 weeks ago"
git log --until="2024-01-01"
git log --grep="bug fix"
git log -- <file>        # File history

# Statistics
git log --stat           # File changes
git log -p              # Show patches
git shortlog            # Group by author
```

### Inspecting Commits
```bash
# Show specific commit
git show <commit>
git show HEAD           # Latest commit
git show HEAD~1         # Previous commit
git show <branch>       # Latest on branch

# Find commits
git log -S "search text"  # Search in changes
git log --grep="pattern"  # Search in messages
```

## ↩️ Undoing Changes

### Unstaging & Discarding
```bash
# Unstage files
git reset HEAD <file>
git restore --staged <file>  # Modern way

# Discard working changes
git checkout -- <file>
git restore <file>         # Modern way

# Discard all local changes
git checkout -- .
git restore .
```

### Reverting Commits
```bash
# Revert commit (creates new commit)
git revert <commit>
git revert HEAD          # Revert last commit

# Reset to previous state
git reset --soft HEAD~1   # Keep changes staged
git reset --mixed HEAD~1  # Keep changes unstaged (default)
git reset --hard HEAD~1   # Discard all changes (DANGEROUS!)

# Reset to specific commit
git reset --hard <commit>
```

## 🏷️ Tags

### Tag Management
```bash
# List tags
git tag
git tag -l "v1.*"       # List matching pattern

# Create tag
git tag v1.0            # Lightweight tag
git tag -a v1.0 -m "Version 1.0"  # Annotated tag

# Tag specific commit
git tag v1.0 <commit>

# Push tags
git push origin <tag>
git push origin --tags   # All tags

# Delete tag
git tag -d <tag>        # Local
git push origin :refs/tags/<tag>  # Remote
```

## 🔍 Stashing

### Save Work Temporarily
```bash
# Stash changes
git stash
git stash save "Message"
git stash -u            # Include untracked files

# List stashes
git stash list

# Apply stash
git stash apply         # Apply most recent
git stash apply stash@{2}  # Apply specific
git stash pop          # Apply and remove

# Remove stash
git stash drop         # Remove most recent
git stash drop stash@{2}
git stash clear        # Remove all
```

## 🔧 Advanced Operations

### Rebase
```bash
# Rebase current branch
git rebase <branch>
git rebase -i HEAD~3    # Interactive rebase last 3 commits

# Continue/abort rebase
git rebase --continue
git rebase --abort
```

### Cherry Pick
```bash
# Apply specific commit
git cherry-pick <commit>
git cherry-pick <commit1> <commit2>
```

### Bisect (Find Bad Commit)
```bash
git bisect start
git bisect bad          # Current is bad
git bisect good <commit>  # Known good commit
# Test and mark as good/bad
git bisect good/bad
git bisect reset        # End bisect
```

## 🔍 Inspection & Cleanup

### File & Repository Info
```bash
# Show file at revision
git show <commit>:<file>

# List files in commit
git ls-tree <commit>

# Show who changed lines
git blame <file>

# Check repository size
git count-objects -v

# Clean untracked files
git clean -n           # Dry run
git clean -f           # Force clean
git clean -fd          # Include directories
```

## 🎯 Useful Aliases

Add these to your `.gitconfig`:

```bash
# Short commands
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.ci commit
git config --global alias.st status

# Pretty log
git config --global alias.lg "log --oneline --graph --decorate --all"

# Last commit
git config --global alias.last "log -1 HEAD"

# Unstage
git config --global alias.unstage "reset HEAD --"

# Amend
git config --global alias.amend "commit --amend --no-edit"
```

## 💡 Pro Tips

### Command Shortcuts
- Use `@{-1}` to refer to previous branch
- Use `-` as shorthand for previous branch
- Use `HEAD^` for parent commit
- Use `HEAD~n` for n commits back

### Examples
```bash
git checkout -        # Switch to previous branch
git merge -          # Merge previous branch
git checkout @{-2}   # Switch to branch before last
git diff HEAD~3      # Compare with 3 commits ago
```

---

📚 For more detailed explanations, see the [Git Glossary](./glossary.md)
