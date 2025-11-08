# Exercise 4: Merge Master 🔀

## Scenario

You're managing a website project where multiple developers are working on different features. Your job is to integrate everyone's work while handling conflicts gracefully.

## Learning Objectives

- Perform different types of merges
- Resolve merge conflicts
- Understand merge strategies
- Handle complex merge scenarios

## Setup

```bash
# Create project
mkdir merge-practice
cd merge-practice
git init

# Create main website
cat > index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Company Website</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <header>
        <h1>Welcome to TechCorp</h1>
    </header>
    <main>
        <section id="about">
            <h2>About Us</h2>
            <p>We are a technology company.</p>
        </section>
        <section id="services">
            <h2>Our Services</h2>
            <p>Coming soon...</p>
        </section>
    </main>
    <footer>
        <p>Copyright 2024 TechCorp</p>
    </footer>
</body>
</html>
EOF

cat > styles.css << 'EOF'
body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
}

header {
    background: #333;
    color: white;
    padding: 1rem;
}

main {
    padding: 2rem;
}

footer {
    background: #333;
    color: white;
    text-align: center;
    padding: 1rem;
}
EOF

git add .
git commit -m "Initial website structure"
```

## Tasks

### Task 1: Fast-Forward Merge

Create a feature that can be fast-forwarded:

```bash
# Create feature branch
git checkout -b feature/contact-info

# Add contact section
sed -i '' '/<\/main>/i\
        <section id="contact">\
            <h2>Contact Us</h2>\
            <p>Email: info@techcorp.com</p>\
            <p>Phone: 555-0100</p>\
        </section>' index.html

git add index.html
git commit -m "Add contact information section"

# Fast-forward merge
git checkout main
git merge feature/contact-info

# Verify it was fast-forward
git log --oneline --graph
```

**Question**: Why was this a fast-forward merge?

### Task 2: Three-Way Merge

Create a situation requiring a three-way merge:

```bash
# Work on main branch
git checkout main
echo "/* Updated styles */" >> styles.css
git add styles.css
git commit -m "Update styles on main"

# Create and work on feature
git checkout -b feature/team-section
sed -i '' 's/We are a technology company/We are a technology company focused on innovation/' index.html

# Add team section
sed -i '' '/<section id="about">/a\
        </section>\
        <section id="team">\
            <h2>Our Team</h2>\
            <p>Meet our talented team of developers.</p>' index.html

git add index.html
git commit -m "Add team section and update about text"

# Meanwhile, update main again
git checkout main
echo "// JavaScript initialization" > script.js
git add script.js
git commit -m "Add JavaScript file"

# Now merge feature (three-way merge)
git merge feature/team-section

# View the merge commit
git log --oneline --graph
```

### Task 3: Create and Resolve Conflicts

```bash
# Setup conflicting branches
git checkout -b feature/new-header
sed -i '' 's/Welcome to TechCorp/TechCorp - Innovation First/' index.html
sed -i '' 's/background: #333/background: #0066cc/' styles.css
git add .
git commit -m "Update header text and color to blue"

git checkout main
git checkout -b feature/brand-update
sed -i '' 's/Welcome to TechCorp/TechCorp Solutions - Your Partner in Technology/' index.html
sed -i '' 's/background: #333/background: #ff6600/' styles.css
git add .
git commit -m "Update branding with orange theme"

# Merge first branch
git checkout main
git merge feature/new-header

# Try to merge second branch (CONFLICTS!)
git merge feature/brand-update
```

#### Resolve the Conflicts

```bash
# Check conflict status
git status

# View conflicts
cat index.html
cat styles.css

# Manually edit files to resolve
# Choose the best parts from both versions
# Remove conflict markers: <<<<<<<, =======, >>>>>>>

# After editing, stage resolved files
git add index.html styles.css

# Complete the merge
git commit -m "Merge feature/brand-update: Combined branding updates"

# Verify resolution
git log --oneline --graph --all
```

### Task 4: Merge with Strategy

```bash
# Create conflicting changes for strategy testing
git checkout -b feature/config
echo "config = { version: '1.0' }" > config.js
git add config.js
git commit -m "Add config with version 1.0"

git checkout main
git checkout -b feature/settings
echo "config = { version: '2.0' }" > config.js
git add config.js
git commit -m "Add config with version 2.0"

# Merge with "ours" strategy (keep our version)
git checkout main
git merge feature/config
git merge -s ours feature/settings -m "Merge settings keeping our config"

# Check which version won
cat config.js  # Should show version 1.0
```

### Task 5: Complex Multi-Branch Merge

```bash
# Create a complex scenario
git checkout main

# Developer A: Updates footer
git checkout -b dev-a-footer
sed -i '' 's/Copyright 2024/© 2024/' index.html
echo "footer { font-size: 0.9em; }" >> styles.css
git add . && git commit -m "Dev A: Modernize footer"

# Developer B: Updates services
git checkout main
git checkout -b dev-b-services
sed -i '' 's/Coming soon.../We offer web development, consulting, and support./' index.html
git add . && git commit -m "Dev B: Add service details"

# Developer C: Adds navigation
git checkout main
git checkout -b dev-c-nav
sed -i '' '/<\/header>/i\
        <nav>\
            <a href="#about">About</a>\
            <a href="#services">Services</a>\
            <a href="#contact">Contact</a>\
        </nav>' index.html
echo "nav { background: #555; padding: 0.5rem; }" >> styles.css
echo "nav a { color: white; margin: 0 1rem; }" >> styles.css
git add . && git commit -m "Dev C: Add navigation menu"

# Merge all branches
git checkout main
echo "=== Merging Developer A's work ===" 
git merge dev-a-footer -m "Merge: Footer updates from Dev A"

echo "=== Merging Developer B's work ===" 
git merge dev-b-services -m "Merge: Service details from Dev B"

echo "=== Merging Developer C's work ===" 
git merge dev-c-nav -m "Merge: Navigation from Dev C"

# View the complete merge history
git log --oneline --graph --all
```

## 🎯 Advanced Challenges

### Challenge 1: Abort and Retry Merge

```bash
# Start a merge that will conflict
git checkout -b conflict-branch
echo "Conflicting content" > test.txt
git add . && git commit -m "Add test file"

git checkout main
echo "Different content" > test.txt
git add . && git commit -m "Add different test file"

git merge conflict-branch

# Abort the merge
git merge --abort

# Verify clean state
git status

# Prepare better and retry
git merge conflict-branch
# Resolve and commit
```

### Challenge 2: Squash Merge

```bash
# Create feature with multiple commits
git checkout -b feature/many-commits
echo "Step 1" > feature.txt
git add . && git commit -m "WIP: Start feature"
echo "Step 2" >> feature.txt
git add . && git commit -m "WIP: Continue feature"
echo "Step 3" >> feature.txt
git add . && git commit -m "Complete feature"

# Squash merge (combines all commits into one)
git checkout main
git merge --squash feature/many-commits
git commit -m "Add new feature (squashed from 3 commits)"

# Compare history
git log --oneline
```

### Challenge 3: Merge with Rerere

```bash
# Enable rerere (reuse recorded resolution)
git config rerere.enabled true

# Create a conflict situation
git checkout -b rerere-test
echo "Version A" > rerere-file.txt
git add . && git commit -m "Version A"

git checkout main
echo "Version B" > rerere-file.txt
git add . && git commit -m "Version B"

# Merge and resolve
git merge rerere-test
# Manually resolve to "Version C"
echo "Version C" > rerere-file.txt
git add rerere-file.txt
git commit -m "Resolved to Version C"

# Reset and try again - Git remembers!
git reset --hard HEAD~1
git merge rerere-test
# Git automatically applies the previous resolution!
```

## 📊 Merge Strategy Comparison

Document your findings:

| Strategy | Use Case | Result |
|----------|----------|---------|
| Fast-forward | Linear history, no divergence | No merge commit |
| Three-way | Standard merge with diverged branches | Merge commit with 2 parents |
| Squash | Clean history, hide WIP commits | Single commit, no branch history |
| Ours | Keep current branch's version entirely | Ignores other branch changes |

## ✅ Skills Checklist

- [ ] Performed fast-forward merge
- [ ] Performed three-way merge
- [ ] Resolved merge conflicts manually
- [ ] Used merge strategies (ours, squash)
- [ ] Aborted a merge in progress
- [ ] Merged multiple branches
- [ ] Understood merge commit structure
- [ ] Used git log to visualize merges

## 💡 Best Practices Learned

1. **Always pull before merging** to reduce conflicts
2. **Test after merging** - working code + working code ≠ working merge
3. **Commit before merging** to ensure clean state
4. **Use descriptive merge messages** for history clarity
5. **Consider squash merging** for feature branches with many WIP commits

---

🚀 **Next**: [Exercise 5: Collaboration Simulation](./05-collaboration.md)
