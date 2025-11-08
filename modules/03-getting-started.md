# 🚀 Module 3: Getting Started with Git

## Creating Your First Repository

### Two Ways to Start

```
┌────────────────────────┐      ┌────────────────────────┐
│   Start Fresh          │  OR  │   Clone Existing       │
│                        │      │                        │
│   git init            │      │   git clone <url>      │
│   (New project)       │      │   (Copy from remote)   │
└────────────────────────┘      └────────────────────────┘
```

## 🆕 Method 1: Initialize a New Repository

### Step-by-Step Visual Guide

```
STEP 1: Create Project Folder
📁 my-awesome-project/        (Empty folder)

STEP 2: Initialize Git
📁 my-awesome-project/
└── 📁 .git/                  (Git creates this)

STEP 3: Your First File
📁 my-awesome-project/
├── 📁 .git/
└── 📄 README.md              (You create this)

STEP 4: First Commit
📁 my-awesome-project/        ●──── Commit #1
├── 📁 .git/                      "Initial commit"
└── 📄 README.md
```

### Hands-On Example

```bash
# 1. Create and enter project directory
mkdir my-first-repo
cd my-first-repo

# 2. Initialize Git
git init

# You'll see:
# Initialized empty Git repository in /path/to/my-first-repo/.git/

# 3. Check what Git created
ls -la
# Shows .git folder (hidden by default)

# 4. Check status
git status
# Shows: "No commits yet"
```

## 📝 Making Your First Commit

### The Complete Flow

```
     CREATE          STAGE           COMMIT
       📝      →      📦       →       💾
    (Write)        (Prepare)        (Save)
```

### Practical Example

```bash
# 1. Create a README file
echo "# My First Git Project" > README.md
echo "Learning Git is fun!" >> README.md

# 2. Check status (see untracked files)
git status

# Output:
# On branch main
# No commits yet
# Untracked files:
#   (use "git add <file>..." to include in what will be committed)
#     README.md           ← In RED

# 3. Stage the file
git add README.md

# 4. Check status again (see staged files)
git status

# Output:
# Changes to be committed:
#   (use "git rm --cached <file>..." to unstage)
#     new file: README.md  ← In GREEN

# 5. Commit with message
git commit -m "Initial commit: Added README"

# Output shows:
# [main (root-commit) abc1234] Initial commit: Added README
#  1 file changed, 2 insertions(+)
#  create mode 100644 README.md
```

## 📊 Understanding Git Status Output

### Status Colors and Meanings

```
git status

🔴 RED = Not staged (in working directory only)
🟢 GREEN = Staged (ready to commit)
⚪ Not shown = Unchanged or ignored
```

### Common Status Messages

```bash
# Untracked file (never been committed)
Untracked files:
    newfile.txt

# Modified file (changed since last commit)
Changes not staged for commit:
    modified: existingfile.txt

# Staged file (ready to commit)
Changes to be committed:
    new file: newfile.txt
    modified: existingfile.txt

# Clean working directory
nothing to commit, working tree clean
```

## 🎯 The .gitignore File

### What It Does

Tells Git which files to ignore (never track).

```
my-project/
├── .git/
├── .gitignore        ← Lists files to ignore
├── src/
│   └── app.js       ← Tracked
├── node_modules/    ← Ignored (too many files)
├── .env             ← Ignored (contains secrets)
└── dist/            ← Ignored (generated files)
```

### Common .gitignore Patterns

```bash
# Create .gitignore
touch .gitignore

# Add common patterns
cat > .gitignore << 'EOF'
# Dependencies
node_modules/
vendor/

# Environment files
.env
.env.local

# Build outputs
dist/
build/
*.exe
*.dll

# IDE files
.vscode/
.idea/
*.swp

# OS files
.DS_Store
Thumbs.db

# Logs
*.log
logs/

# Temporary files
*.tmp
temp/
EOF
```

## 📈 Viewing History

### See Your Commits

```bash
# Simple log
git log

# Pretty one-line log
git log --oneline

# Visual graph (great for branches)
git log --oneline --graph --all

# Detailed view of last 3 commits
git log -3 --stat
```

### Visual Representation of Log

```
git log --oneline --graph

* 3a4f5b6 (HEAD -> main) Added new feature
* 2b3c4d5 Fixed bug in login
* 1a2b3c4 Initial commit

Each * is a commit, newest at top
```

## 🎮 Complete Exercise: Build a Recipe Book

Let's practice everything with a real project:

```bash
# 1. Setup project
mkdir recipe-book
cd recipe-book
git init

# 2. Create initial files
echo "# Grandma's Recipe Book" > README.md
echo "A collection of family recipes" >> README.md

mkdir recipes
echo "# Chocolate Chip Cookies" > recipes/cookies.md
echo "## Ingredients" >> recipes/cookies.md
echo "- 2 cups flour" >> recipes/cookies.md
echo "- 1 cup sugar" >> recipes/cookies.md

# 3. Setup .gitignore
echo "*.tmp" > .gitignore
echo "secret-recipes/" >> .gitignore

# 4. Check status
git status

# 5. Stage everything
git add .

# 6. Review what's staged
git status
git diff --staged

# 7. First commit
git commit -m "Initial commit: Added README and first recipe"

# 8. Make changes
echo "- 1 cup chocolate chips" >> recipes/cookies.md
echo "## Instructions" >> recipes/cookies.md
echo "1. Mix ingredients" >> recipes/cookies.md
echo "2. Bake at 350°F for 12 minutes" >> recipes/cookies.md

# 9. See what changed
git diff

# 10. Stage and commit changes
git add recipes/cookies.md
git commit -m "Completed cookie recipe with instructions"

# 11. View history
git log --oneline
```

## 💡 Best Practices for Commits

### Good Commit Messages

```
✅ GOOD:
- "Add user authentication feature"
- "Fix null pointer exception in payment module"
- "Update README with installation instructions"

❌ BAD:
- "Fixed stuff"
- "asdfasdf"
- "Work in progress"
- "Monday's work"
```

### Commit Message Format

```
<type>: <subject>

[optional body]

[optional footer]

Example:
feat: Add shopping cart functionality

Implemented basic cart operations including add, remove, 
and update quantity. Cart data persists in localStorage.

Closes #123
```

## 🔍 Troubleshooting Common Issues

### Issue 1: Committed Wrong File

```bash
# If you haven't pushed yet:
git reset HEAD~1  # Undo last commit, keep changes
# Then recommit correctly
```

### Issue 2: Wrong Commit Message

```bash
# Amend the last commit message
git commit --amend -m "Correct message"
```

### Issue 3: Forgot to Add File

```bash
# Add the forgotten file
git add forgotten-file.txt
# Amend to include it in last commit
git commit --amend --no-edit
```

## 📊 Visual Summary: Your Git Journey So Far

```
START                                          NOW
  │                                             │
  ●─────────●─────────●─────────●─────────●────▶
  │         │         │         │         │
 init    1st file  1st commit  2nd file  2nd commit

You can now:
✅ Initialize repositories
✅ Track files
✅ Make commits
✅ View history
✅ Ignore files
```

## 🔑 Commands Mastered

| Command | What It Does |
|---------|--------------|
| `git init` | Create new repository |
| `git add <file>` | Stage specific file |
| `git add .` | Stage all changes |
| `git commit -m "msg"` | Save snapshot with message |
| `git status` | Check working tree status |
| `git log` | View commit history |
| `git diff` | See unstaged changes |
| `git diff --staged` | See staged changes |

---

✅ **Ready for branching?** Continue to [Module 4: Branching Basics](04-branching.md)
