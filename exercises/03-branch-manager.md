# Exercise 3: Branch Manager 🌳

## Scenario

You're the lead developer of a web application. Your team needs to work on multiple features simultaneously without interfering with each other. Master the art of branching!

## Learning Objectives

- Create and manage branches effectively
- Switch between branches
- Understand branch strategies
- Organize parallel development

## Setup

```bash
# Create project
mkdir webapp-branches
cd webapp-branches
git init

# Create initial structure
cat > index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>My Web App</title>
</head>
<body>
    <header>
        <h1>My Web App</h1>
    </header>
    <main>
        <p>Welcome to our application!</p>
    </main>
</body>
</html>
EOF

cat > app.js << 'EOF'
console.log('App initialized');

function init() {
    console.log('Starting application...');
}

init();
EOF

cat > style.css << 'EOF'
body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
}

header {
    background-color: #333;
    color: white;
    padding: 1rem;
}
EOF

# Initial commit
git add .
git commit -m "Initial web app setup"
```

## Tasks

### Task 1: Create Feature Branches

You have three features to develop in parallel:
1. User authentication system
2. Dark mode theme
3. Search functionality

```bash
# View current branch
git branch
git status

# Create branches for each feature
git branch feature/auth
git branch feature/dark-mode
git branch feature/search

# List all branches
git branch

# See more branch details
git branch -v
```

### Task 2: Develop Authentication Feature

```bash
# Switch to auth branch
git checkout feature/auth
# Or use: git switch feature/auth

# Verify you're on the right branch
git branch

# Add authentication files
cat > auth.js << 'EOF'
// Authentication Module
function login(username, password) {
    console.log(`Logging in user: ${username}`);
    // TODO: Implement actual authentication
    return true;
}

function logout() {
    console.log('User logged out');
}

export { login, logout };
EOF

cat > login.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
</head>
<body>
    <h2>Login</h2>
    <form>
        <input type="text" placeholder="Username">
        <input type="password" placeholder="Password">
        <button>Login</button>
    </form>
</body>
</html>
EOF

# Update app.js to include auth
echo "import { login, logout } from './auth.js';" | cat - app.js > temp && mv temp app.js

# Commit authentication feature
git add .
git commit -m "Add user authentication module"

# See the branch divergence
git log --oneline --graph --all
```

### Task 3: Develop Dark Mode Feature

```bash
# Switch to dark mode branch
git checkout feature/dark-mode

# Notice: auth files are gone! (they're only in feature/auth)
ls -la

# Add dark mode styles
cat > dark-mode.css << 'EOF'
/* Dark Mode Styles */
body.dark-mode {
    background-color: #1a1a1a;
    color: #ffffff;
}

body.dark-mode header {
    background-color: #000000;
}

body.dark-mode a {
    color: #6db3f2;
}
EOF

# Add dark mode toggle to HTML
sed -i '' '/<\/header>/a\
    <button id="dark-mode-toggle">Toggle Dark Mode</button>' index.html

# Add dark mode JavaScript
cat > dark-mode.js << 'EOF'
// Dark Mode Toggle
function toggleDarkMode() {
    document.body.classList.toggle('dark-mode');
    localStorage.setItem('darkMode', document.body.classList.contains('dark-mode'));
}

// Load saved preference
if (localStorage.getItem('darkMode') === 'true') {
    document.body.classList.add('dark-mode');
}

document.getElementById('dark-mode-toggle')?.addEventListener('click', toggleDarkMode);
EOF

# Commit dark mode feature
git add .
git commit -m "Implement dark mode toggle"

# Compare branches
git log --oneline --graph --all
```

### Task 4: Develop Search Feature

```bash
# Create and switch in one command
git checkout -b feature/search main
# This creates feature/search from main and switches to it

# Add search functionality
cat > search.js << 'EOF'
// Search Module
function search(query) {
    console.log(`Searching for: ${query}`);
    // Mock search results
    return [
        { title: 'Result 1', url: '/page1' },
        { title: 'Result 2', url: '/page2' }
    ];
}

function displayResults(results) {
    results.forEach(result => {
        console.log(`- ${result.title}: ${result.url}`);
    });
}

export { search, displayResults };
EOF

# Add search box to HTML
sed -i '' '/<\/header>/i\
    <input type="search" placeholder="Search..." id="search-box">' index.html

# Commit search feature
git add .
git commit -m "Add search functionality"
```

### Task 5: Branch Comparison

```bash
# See all branches with last commit
git branch -v

# See which branches are merged into main
git checkout main
git branch --merged

# See which branches are NOT merged
git branch --no-merged

# Compare branches
git diff main..feature/auth
git diff feature/auth..feature/dark-mode

# See what's unique to each branch
git log main..feature/auth --oneline
git log main..feature/dark-mode --oneline
git log main..feature/search --oneline
```

### Task 6: Working with Remote Branches

```bash
# Simulate remote branches (normally these come from git fetch)
git branch -r  # No remote branches yet

# If you had a remote, you'd push branches like this:
# git push origin feature/auth
# git push origin feature/dark-mode
# git push origin feature/search

# Track a remote branch (simulation)
git branch --set-upstream-to=main feature/auth

# See tracking information
git branch -vv
```

### Task 7: Branch Cleanup Strategy

```bash
# Create some experimental branches
git checkout -b experiment/test-1 main
echo "test" > test1.txt
git add . && git commit -m "Test 1"

git checkout -b experiment/test-2 main
echo "test" > test2.txt
git add . && git commit -m "Test 2"

git checkout -b bugfix/critical-fix main
echo "// Bug fix" >> app.js
git add . && git commit -m "Fix critical bug"

# View all branches (getting messy!)
git branch

# Organize view by pattern
git branch --list "feature/*"
git branch --list "experiment/*"

# Delete an experimental branch
git checkout main
git branch -d experiment/test-1  # Safe delete
# If not merged: git branch -D experiment/test-1
```

## 🎯 Bonus Challenges

### Challenge 1: Advanced Branch Creation

```bash
# Create branch from specific commit
git log --oneline
# Note a commit hash
git branch from-old-commit <commit-hash>

# Create branch from another branch
git branch feature/auth-v2 feature/auth

# Create orphan branch (no history)
git checkout --orphan docs
echo "# Documentation" > README.md
git add . && git commit -m "Start documentation"
git checkout main
```

### Challenge 2: Branch Renaming and Moving

```bash
# Rename current branch
git checkout feature/search
git branch -m feature/search-functionality

# Rename any branch
git branch -m feature/search-functionality feature/search

# Copy a branch
git checkout -b feature/auth-backup feature/auth
```

### Challenge 3: Branch Visualization

```bash
# Create custom alias for pretty branch view
git config --global alias.branches "log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --all"

# Use the alias
git branches

# Show branch creation/merge points
git log --graph --oneline --all --simplify-by-decoration
```

## 📊 Branch Strategy Report

Create a branching strategy document:

```markdown
## Branching Strategy

### Branch Types
- **main**: Production-ready code
- **feature/***: New features
- **bugfix/***: Bug fixes
- **hotfix/***: Urgent production fixes
- **experiment/***: Experimental code

### Current Branches
- [ ] feature/auth - Authentication system
- [ ] feature/dark-mode - Dark theme
- [ ] feature/search - Search functionality
- [ ] bugfix/critical-fix - Critical bug fix

### Merge Plan
1. First: bugfix/critical-fix → main
2. Then: feature/auth → main
3. Then: feature/dark-mode → main
4. Finally: feature/search → main
```

## ✅ Skills Mastered

- [ ] Created branches with `git branch`
- [ ] Switched branches with `git checkout` and `git switch`
- [ ] Created and switched with `git checkout -b`
- [ ] Listed branches with various options
- [ ] Compared branches with `git diff`
- [ ] Deleted branches safely
- [ ] Understood branch isolation
- [ ] Managed multiple features in parallel

## 📚 Commands Learned

| Command | Purpose |
|---------|---------|
| `git branch` | List/create branches |
| `git branch -v` | List with details |
| `git checkout <branch>` | Switch branches |
| `git checkout -b <branch>` | Create and switch |
| `git switch <branch>` | Modern switch |
| `git branch -d <branch>` | Delete merged branch |
| `git branch --merged` | Show merged branches |
| `git diff <branch1>..<branch2>` | Compare branches |
| `git log <branch1>..<branch2>` | Show unique commits |

---

🚀 **Ready to merge?** Continue to [Exercise 4: Merge Master](./04-merge-master.md)
