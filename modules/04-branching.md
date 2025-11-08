# 🌳 Module 4: Branching Basics

## What is a Branch?

A branch is an **independent line of development**. Think of it as creating a parallel universe for your code.

### Visual Concept: Timeline Branching

```
                    feature branch
                   ╱──●──●──●──╲
                  ╱              ╲ (merge)
main    ●────●────●────────────────●────●──→
              ↑                          ↑
         branch created              branches merged
```

## 🎯 Why Use Branches?

### Without Branches (Risky!)
```
main: ●──●──●──💥──●──●
            ↑
      Broken commit affects everyone!
```

### With Branches (Safe!)
```
feature: ────────●──●──💥──✓ (fix before merging)
               ╱
main:    ●──●──●────────────●──→
                           ↑
                    Clean main branch!
```

## 📊 Real-World Analogy

Branches are like **drafts of a document**:

```
Master Document (main branch)
    │
    ├── Draft A: Adding Chapter 3
    ├── Draft B: Fixing typos
    └── Draft C: Reformatting
    
All drafts can be worked on simultaneously
without affecting the master document!
```

## 🛠️ Basic Branch Commands

### Creating and Switching Branches

```bash
# See all branches (* marks current branch)
git branch
# Output:
# * main

# Create new branch
git branch feature-login

# Switch to new branch
git checkout feature-login
# OR use modern command:
git switch feature-login

# Create AND switch in one command
git checkout -b feature-navbar
# OR
git switch -c feature-navbar
```

### Visual: Branch Pointer Movement

```
Before creating branch:
main
  ↓
  ●──●──●
       ↑
      HEAD

After creating 'feature' branch:
main & feature
       ↓
  ●──●──●
       ↑
      HEAD

After committing on 'feature':
main
  ↓
  ●──●──●
         ╲
          ●  ← feature (HEAD is here)
```

## 🎮 Hands-On Exercise: Building Features Safely

### Setup: Create a Website Project

```bash
# 1. Initialize project
mkdir my-website
cd my-website
git init

# 2. Create initial files
cat > index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>My Website</title>
</head>
<body>
    <h1>Welcome to My Website</h1>
    <p>This is the main page.</p>
</body>
</html>
EOF

cat > style.css << 'EOF'
body {
    font-family: Arial, sans-serif;
    margin: 20px;
}
h1 {
    color: #333;
}
EOF

# 3. Initial commit
git add .
git commit -m "Initial website setup"
```

### Exercise 1: Add Navigation Bar

```bash
# 1. Create and switch to new branch
git checkout -b add-navbar

# 2. Modify index.html (add navbar)
cat > index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>My Website</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <nav>
        <a href="/">Home</a>
        <a href="/about">About</a>
        <a href="/contact">Contact</a>
    </nav>
    <h1>Welcome to My Website</h1>
    <p>This is the main page.</p>
</body>
</html>
EOF

# 3. Update CSS
cat >> style.css << 'EOF'
nav {
    background-color: #444;
    padding: 10px;
}
nav a {
    color: white;
    margin: 0 10px;
    text-decoration: none;
}
EOF

# 4. Commit changes
git add .
git commit -m "Add navigation bar"

# 5. See branch visualization
git log --oneline --graph --all
```

### Exercise 2: Work on Multiple Features

```bash
# 1. Switch back to main
git checkout main

# 2. Create another feature branch
git checkout -b add-footer

# 3. Add footer (notice: no navbar here!)
cat >> index.html << 'EOF'
    <footer>
        <p>&copy; 2024 My Website. All rights reserved.</p>
    </footer>
</body>
</html>
EOF

# 4. Style the footer
cat >> style.css << 'EOF'
footer {
    margin-top: 50px;
    padding: 20px;
    background-color: #f0f0f0;
    text-align: center;
}
EOF

# 5. Commit footer changes
git add .
git commit -m "Add footer section"

# 6. View branch structure
git log --oneline --graph --all
```

## 📊 Understanding Branch Divergence

After the exercises above, your branches look like this:

```
           add-navbar
          ╱──────●──────╮ "Add navigation bar"
         ╱               ╲
main ───●─────────────────╯───
         ╲
          ╲──────●──────╯ "Add footer section"
           add-footer
```

Each branch has different changes that don't affect each other!

## 🔄 Switching Between Branches

### What Happens When You Switch?

```bash
# On 'add-navbar' branch - has navbar
git checkout add-navbar
cat index.html  # Shows navbar

# Switch to 'add-footer' branch - has footer, NO navbar
git checkout add-footer
cat index.html  # Shows footer but no navbar

# Switch to 'main' - has neither
git checkout main
cat index.html  # Original version
```

Git automatically updates your files to match the branch!

## 🏷️ Branch Naming Conventions

### Good Branch Names

```
✅ GOOD:
- feature/user-authentication
- bugfix/login-error
- hotfix/security-patch
- feature/shopping-cart
- refactor/database-queries

❌ BAD:
- my-branch
- test
- stuff
- branch1
- johns-work
```

### Common Prefixes

| Prefix | Purpose | Example |
|--------|---------|---------|
| `feature/` | New functionality | `feature/payment-gateway` |
| `bugfix/` | Fix non-critical bug | `bugfix/typo-in-header` |
| `hotfix/` | Urgent production fix | `hotfix/security-vulnerability` |
| `refactor/` | Code improvements | `refactor/api-endpoints` |
| `docs/` | Documentation | `docs/api-documentation` |

## 🗑️ Deleting Branches

### When and How to Delete

```bash
# Delete a merged branch (safe)
git branch -d feature-navbar

# Force delete unmerged branch (careful!)
git branch -D experimental-feature

# Can't delete current branch
git branch -d main
# Error: Cannot delete branch 'main' checked out
```

## 📈 Advanced: Visualizing Branches

### Using Git Log

```bash
# Beautiful branch visualization
git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --all

# Simpler version
git log --oneline --graph --all

# Last 10 commits only
git log --oneline --graph --all -10
```

### Example Output

```
* 3a4f5b6 (HEAD -> feature) Add new feature
| * 2b3c4d5 (bugfix) Fix critical bug
|/
* 1a2b3c4 (main) Initial commit
```

## 💡 Pro Tips

1. **Branch early, branch often**: Create branches for any experimental work
2. **Keep branches focused**: One feature/fix per branch
3. **Delete merged branches**: Keep your branch list clean
4. **Use descriptive names**: `feature/user-login` not `branch1`
5. **Update from main regularly**: Prevent large merge conflicts

## 🎯 Practice Project: Blog System

Create a complete branching workflow:

```bash
# Setup
mkdir blog-system
cd blog-system
git init

# Create basic structure on main
echo "# My Blog" > README.md
echo "console.log('Blog App');" > app.js
git add .
git commit -m "Initial blog setup"

# Feature 1: Add post functionality
git checkout -b feature/add-posts
echo "function createPost() { /* ... */ }" >> app.js
git add .
git commit -m "Add post creation feature"

# Feature 2: Add comments (from main)
git checkout main
git checkout -b feature/add-comments
echo "function addComment() { /* ... */ }" >> app.js
git add .
git commit -m "Add commenting feature"

# Feature 3: Add search (from main)
git checkout main
git checkout -b feature/add-search
echo "function searchPosts() { /* ... */ }" >> app.js
git add .
git commit -m "Add search functionality"

# View your parallel development
git log --oneline --graph --all
```

## 🔑 Commands Learned

| Command | Purpose |
|---------|---------|
| `git branch` | List branches |
| `git branch <name>` | Create branch |
| `git checkout <branch>` | Switch branches |
| `git checkout -b <branch>` | Create and switch |
| `git switch <branch>` | Modern switch command |
| `git switch -c <branch>` | Modern create and switch |
| `git branch -d <branch>` | Delete merged branch |
| `git branch -D <branch>` | Force delete branch |
| `git log --graph --all` | Visualize branches |

## 📚 Key Concepts

| Concept | Explanation |
|---------|------------|
| **Branch** | Independent line of development |
| **HEAD** | Pointer to current branch |
| **main/master** | Default primary branch |
| **Feature branch** | Branch for new functionality |
| **Branch divergence** | When branches have different commits |

---

✅ **Ready to combine branches?** Continue to [Module 5: Merging & Conflicts](05-merging-conflicts.md)
