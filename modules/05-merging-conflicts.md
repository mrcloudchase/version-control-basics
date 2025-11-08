# 🔀 Module 5: Merging & Conflict Resolution

## What is Merging?

Merging is **combining changes from different branches** into one unified history.

### Visual Concept

```
BEFORE MERGE:
              feature
             ╱──●──●──╮
            ╱          ╲ (merge)
main ──●──●──●          ╲
                         ↓
AFTER MERGE:            
main ──●──●──●──────────●──→
              ╲        ╱
               ╲──●──●╱
                feature
```

## Types of Merges

### 1. Fast-Forward Merge (Simple Case)

When main hasn't changed since branch was created:

```
BEFORE:
main ──●──●──●
              ╲
               ╲──●──●──● feature

AFTER (Fast-forward):
main ──●──●──●──●──●──● (main moves forward)
                      ↑
                    feature
```

### 2. Three-Way Merge (Common Case)

When both branches have new commits:

```
BEFORE:
         ╱──●──●──╮ feature
        ╱          ╲
main ──●──●──●──●   ╲
              ↑      ↓
         new commits  merge commit

AFTER:
main ──●──●──●──●──●── (merge commit)
         ╲        ╱
          ╲──●──●╱
```

## 🎯 Basic Merge Process

### Step-by-Step

```bash
# 1. Switch to target branch (usually main)
git checkout main

# 2. Merge feature branch
git merge feature-branch

# 3. If successful, done!
# If conflicts, resolve them first
```

## 🔥 Understanding Merge Conflicts

### What Causes Conflicts?

Conflicts occur when **the same part of a file** is changed differently in two branches.

```
Branch A: Changes line 5 to "Hello World"
Branch B: Changes line 5 to "Hello Git"
                    ↓
               CONFLICT!
         Git doesn't know which to keep
```

### Visual Example of a Conflict

```
File on main:          File on feature:
line 3: apple          line 3: apple
line 4: banana    ≠    line 4: berry    ← CONFLICT!
line 5: cherry         line 5: cherry

Git marks the conflict in the file:
line 3: apple
<<<<<<< HEAD
line 4: banana
=======
line 4: berry
>>>>>>> feature
line 5: cherry
```

## 🛠️ Hands-On: Creating and Resolving Conflicts

### Setup: Conflict Scenario

```bash
# 1. Create new repository
mkdir conflict-practice
cd conflict-practice
git init

# 2. Create initial file
cat > story.txt << 'EOF'
Once upon a time,
There was a brave knight.
The knight had a sword.
The end.
EOF

git add story.txt
git commit -m "Initial story"

# 3. Create first branch and modify
git checkout -b version-a
cat > story.txt << 'EOF'
Once upon a time,
There was a brave knight.
The knight had a magical sword.
The knight saved the kingdom.
The end.
EOF

git add story.txt
git commit -m "Add magical sword and kingdom saving"

# 4. Create conflicting branch
git checkout main
git checkout -b version-b
cat > story.txt << 'EOF'
Once upon a time,
There was a brave knight.
The knight had a rusty sword.
The knight went on an adventure.
The end.
EOF

git add story.txt
git commit -m "Add rusty sword and adventure"

# 5. Try to merge (creates conflict)
git checkout main
git merge version-a  # First merge succeeds
git merge version-b  # This creates conflict!
```

### Understanding Conflict Markers

```
<<<<<<< HEAD
The knight had a magical sword.
The knight saved the kingdom.
=======
The knight had a rusty sword.
The knight went on an adventure.
>>>>>>> version-b
```

**Explanation:**
- `<<<<<<< HEAD`: Start of current branch's version
- `=======`: Separator between versions
- `>>>>>>> version-b`: End of merging branch's version

### Resolving the Conflict

```bash
# 1. Open the file and decide what to keep
# Edit story.txt to combine both versions:
cat > story.txt << 'EOF'
Once upon a time,
There was a brave knight.
The knight had a magical sword that looked rusty.
The knight went on an adventure and saved the kingdom.
The end.
EOF

# 2. Stage the resolved file
git add story.txt

# 3. Complete the merge
git commit -m "Merge version-b: Combined both storylines"

# 4. View the result
git log --oneline --graph --all
```

## 📊 Merge Strategies

### Strategy 1: Merge (Preserves History)

```
       ╱──●──●──╮
      ╱          ╲
──●──●──────────●── (merge commit)

Pros: Complete history preserved
Cons: Can create complex history
```

### Strategy 2: Rebase (Linear History)

```
BEFORE:     ╱──●──●── feature
       ──●──●──●── main

AFTER:  ──●──●──●──●──●── (linear)
              main  feature

Pros: Clean, linear history
Cons: Rewrites history (dangerous if shared)
```

### Strategy 3: Squash Merge

```
BEFORE:     ╱──●──●──●──●── (many small commits)
       ──●──●── main

AFTER:  ──●──●──●── (one combined commit)
           main

Pros: Clean history, one commit per feature
Cons: Loses granular commit history
```

## 🎮 Practice Exercise: Team Simulation

Simulate a team working on a website:

```bash
# Setup
mkdir team-website
cd team-website
git init

# Initial website
cat > index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Team Website</title>
    <style>
        body { font-family: Arial; }
    </style>
</head>
<body>
    <h1>Welcome</h1>
    <p>Our team website.</p>
</body>
</html>
EOF

git add index.html
git commit -m "Initial website"

# Developer 1: Add header
git checkout -b dev1-header
sed -i '' '/<body>/a\
    <header><nav>Home | About | Contact</nav></header>' index.html
git add index.html
git commit -m "Add navigation header"

# Developer 2: Add footer (from main)
git checkout main
git checkout -b dev2-footer
sed -i '' '/<\/body>/i\
    <footer>Copyright 2024</footer>' index.html
git add index.html
git commit -m "Add footer"

# Developer 3: Change title (from main)
git checkout main
git checkout -b dev3-title
sed -i '' 's/Team Website/Amazing Team Website/' index.html
sed -i '' 's/Welcome/Welcome to Our Site/' index.html
git add index.html
git commit -m "Update titles"

# Merge all branches
git checkout main
git merge dev1-header -m "Merge: Add header"
git merge dev2-footer -m "Merge: Add footer"
git merge dev3-title  # This might conflict!
```

## 🔍 Conflict Resolution Tools

### Using Git's Built-in Tools

```bash
# See conflict status
git status

# See what changed
git diff

# See conflict in 3-way view
git diff --cc

# Abort merge if too complex
git merge --abort

# After resolving, continue
git add <resolved-files>
git commit
```

### Visual Merge Tools

```bash
# Configure merge tool
git config --global merge.tool vimdiff

# Use merge tool
git mergetool
```

## 💡 Best Practices

### 1. Communicate with Team

```
"I'm merging feature-x into main"
"Heads up: big merge coming"
"Resolved conflicts in auth.js"
```

### 2. Pull Before Push

```bash
# Always get latest before merging
git checkout main
git pull origin main
git merge feature-branch
```

### 3. Keep Merges Small

```
✅ Merge frequently (daily/weekly)
❌ Don't wait months to merge
```

### 4. Test After Merging

```bash
# After merge
git merge feature-branch

# Run tests
npm test  # or your test command

# If tests fail, fix before pushing
```

## 🚨 Common Merge Mistakes

### Mistake 1: Merging Wrong Direction

```bash
# WRONG: Merges main into feature
git checkout feature-branch
git merge main

# RIGHT: Merges feature into main
git checkout main
git merge feature-branch
```

### Mistake 2: Force Pushing After Merge

```bash
# DANGEROUS: Overwrites remote history
git push --force

# SAFE: Regular push
git push
```

### Mistake 3: Not Testing After Merge

```
Code works in branch A ✓
Code works in branch B ✓
Merged code broken    ✗  (Always test!)
```

## 📊 Merge vs Rebase Comparison

| Aspect | Merge | Rebase |
|--------|-------|--------|
| History | Non-linear, preserves all | Linear, rewrites history |
| Commits | Creates merge commits | No merge commits |
| Conflicts | Resolve once | May resolve multiple times |
| Team use | Safe for shared branches | Dangerous for shared branches |
| When to use | Public branches, main | Private feature branches |

## 🔑 Commands Reference

| Command | Purpose |
|---------|---------|
| `git merge <branch>` | Merge branch into current |
| `git merge --abort` | Cancel merge in progress |
| `git merge --no-ff` | Force merge commit (no fast-forward) |
| `git diff` | See conflicts |
| `git status` | Check conflict files |
| `git add <file>` | Mark conflict as resolved |
| `git commit` | Complete merge after resolving |

## 📚 Key Terms

| Term | Meaning |
|------|---------|
| **Merge** | Combine branches |
| **Fast-forward** | Simple linear merge |
| **Three-way merge** | Merge with common ancestor |
| **Conflict** | Same lines changed differently |
| **Merge commit** | Commit with two parents |
| **Conflict markers** | `<<<<`, `====`, `>>>>` |

---

✅ **Ready to collaborate?** Continue to [Module 6: Remote Repositories](06-remote-repositories.md)
