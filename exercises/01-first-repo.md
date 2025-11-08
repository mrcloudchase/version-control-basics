# Exercise 1: First Repository 🎯

## Scenario

You're starting a new personal blog project. You need to set up version control to track your progress.

## Learning Objectives

- Initialize a Git repository
- Create and track files
- Make meaningful commits
- View repository history

## Tasks

### Task 1: Initialize Your Blog Project

```bash
# Create project folder
mkdir my-blog
cd my-blog

# Initialize Git repository
git init

# Verify Git was initialized
ls -la  # Should show .git folder
```

✅ **Check**: You should see "Initialized empty Git repository"

### Task 2: Create Initial Files

```bash
# Create a README
echo "# My Personal Blog" > README.md
echo "A place for my thoughts and tutorials" >> README.md

# Create your first blog post
mkdir posts
echo "# My First Post" > posts/first-post.md
echo "Welcome to my blog!" >> posts/first-post.md
echo "Today I learned about Git." >> posts/first-post.md

# Create a simple homepage
cat > index.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>My Blog</title>
</head>
<body>
    <h1>Welcome to My Blog</h1>
    <p>Recent posts will appear here.</p>
</body>
</html>
EOF
```

### Task 3: Check Repository Status

```bash
# See what Git sees
git status
```

**Question**: What color are the files? What does this mean?

### Task 4: Stage Your Files

```bash
# Stage specific files
git add README.md
git add index.html

# Check status again
git status
```

**Question**: What changed in the output? Why is posts/first-post.md different?

```bash
# Stage the remaining file
git add posts/first-post.md

# Alternative: Stage everything
# git add .
```

### Task 5: Make Your First Commit

```bash
# Commit with a descriptive message
git commit -m "Initial commit: Set up blog structure with first post"

# Check status again
git status
```

✅ **Check**: Should show "nothing to commit, working tree clean"

### Task 6: Make More Changes

```bash
# Add more content to your post
echo "" >> posts/first-post.md
echo "## What I Learned" >> posts/first-post.md
echo "- Git tracks changes" >> posts/first-post.md
echo "- Commits are snapshots" >> posts/first-post.md
echo "- Always write clear commit messages" >> posts/first-post.md

# Create a style file
cat > style.css << 'EOF'
body {
    font-family: Arial, sans-serif;
    max-width: 800px;
    margin: 0 auto;
    padding: 20px;
}

h1 {
    color: #333;
}
EOF

# Update HTML to use styles
sed -i '' '/<title>/a\
    <link rel="stylesheet" href="style.css">' index.html
```

### Task 7: Practice Selective Staging

```bash
# Check what changed
git status
git diff  # Shows unstaged changes

# Stage only the CSS file
git add style.css

# Check staged vs unstaged
git status
git diff  # Shows remaining unstaged changes
git diff --staged  # Shows what will be committed

# Commit just the CSS
git commit -m "Add styling to the blog"

# Now stage and commit the rest
git add .
git commit -m "Expand first post with Git learnings"
```

### Task 8: Explore Your History

```bash
# View commit history
git log

# View in one line format
git log --oneline

# View with statistics
git log --stat

# View specific file history
git log -- posts/first-post.md

# See what changed in a specific commit
git show HEAD  # Most recent commit
git show HEAD~1  # One commit back
```

## 🎯 Bonus Challenges

### Challenge 1: Amend a Commit

```bash
# Oops, forgot to add something to the last commit
echo "- Branches allow parallel development" >> posts/first-post.md
git add posts/first-post.md
git commit --amend -m "Expand first post with Git learnings and branching"
```

### Challenge 2: Create an Ignore File

```bash
# Create .gitignore
cat > .gitignore << 'EOF'
# Editor files
*.swp
.vscode/
.idea/

# OS files
.DS_Store
Thumbs.db

# Temporary files
*.tmp
drafts/
EOF

# Test it
mkdir drafts
echo "Work in progress" > drafts/draft.md
touch .DS_Store

git status  # Should not show drafts/ or .DS_Store

git add .gitignore
git commit -m "Add .gitignore file"
```

### Challenge 3: View Detailed Changes

```bash
# See word-by-word diff
git diff --word-diff

# See changes with context
git log -p -2  # Show patches for last 2 commits

# Find who changed what (blame)
echo "Error on this line" >> index.html
git add index.html
git commit -m "Add problematic line"
git blame index.html
```

## ✅ Completion Checklist

- [ ] Repository initialized
- [ ] At least 3 commits made
- [ ] Used both `git add` with specific files and `.`
- [ ] Viewed history with `git log`
- [ ] Checked differences with `git diff`
- [ ] Created a .gitignore file
- [ ] Understand the three states (working, staging, repository)

## 📚 What You've Learned

1. **Initialize** a repository with `git init`
2. **Stage** files with `git add`
3. **Commit** changes with `git commit`
4. **Check status** with `git status`
5. **View history** with `git log`
6. **See changes** with `git diff`
7. **Ignore files** with `.gitignore`

## 🚀 Next Steps

Ready for more? Continue to [Exercise 2: File Detective](./02-file-detective.md)
