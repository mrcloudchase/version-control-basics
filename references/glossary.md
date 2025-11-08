# 📖 Git Terminology Glossary

A comprehensive dictionary of Git terms explained in simple language.

## A

### **Add**
The process of staging files for commit. When you "add" files, you're telling Git which changes you want to include in your next commit.
```bash
git add file.txt
```

### **Amend**
Modifying the most recent commit. Useful for fixing typos in commit messages or adding forgotten files.
```bash
git commit --amend
```

### **Annotated Tag**
A tag that includes metadata like tagger name, email, date, and a tagging message. More informative than lightweight tags.

## B

### **Bare Repository**
A Git repository without a working directory, typically used as a central repository on servers. Contains only the .git folder contents.

### **Bisect**
A binary search tool to find which commit introduced a bug. Git automatically checkouts commits for you to test.

### **Blame**
Shows who last modified each line of a file and when. Despite the name, it's for understanding code history, not finger-pointing!
```bash
git blame file.txt
```

### **Branch**
An independent line of development. Think of it as a parallel universe for your code where you can make changes without affecting the main timeline.

**Visual:**
```
main:     ●──●──●
              ╲
 feature:      ●──●
```

## C

### **Cherry-pick**
Applying changes from specific commits onto your current branch. Like picking specific cherries from a tree.
```bash
git cherry-pick abc123
```

### **Clean**
Removing untracked files from the working directory. Useful for removing build artifacts or temporary files.

### **Clone**
Creating a local copy of a remote repository. This downloads the entire project history.
```bash
git clone https://github.com/user/repo.git
```

### **Commit**
A snapshot of your repository at a specific point in time. Each commit has a unique ID (SHA-1 hash) and contains your changes plus metadata.

**Anatomy:**
- Unique ID (hash)
- Author information  
- Timestamp
- Commit message
- Parent commit(s)
- Tree (snapshot of files)

### **Conflict**
Occurs when Git can't automatically merge changes because the same part of a file was modified differently in two branches.

**Conflict Markers:**
```
<<<<<<< HEAD
Your changes
=======
Their changes
>>>>>>> branch-name
```

## D

### **Detached HEAD**
When HEAD points directly to a commit instead of a branch. You're not on any branch, just viewing a specific commit.

### **Diff**
Shows the differences between commits, branches, or your working directory and staging area.
```bash
git diff              # Working vs staging
git diff --staged    # Staging vs last commit  
git diff HEAD~2      # Current vs 2 commits ago
```

### **Dirty**
A working directory with uncommitted changes. The opposite of "clean."

## F

### **Fast-forward**
A type of merge where Git simply moves the branch pointer forward because there's a direct linear path. No merge commit needed.

**Before:**
```
main: ●──●
           ╲
feature:    ●──●
```

**After fast-forward:**
```
main: ●──●──●──●
```

### **Fetch**
Downloads objects and refs from a remote repository but doesn't merge them. Like checking your mailbox without opening the letters.
```bash
git fetch origin
```

### **Fork**
A personal copy of someone else's repository on GitHub/GitLab. Allows you to experiment without affecting the original project.

## G

### **Git**
A distributed version control system created by Linus Torvalds in 2005. The name is British slang for "unpleasant person" - Linus named it after himself as a joke!

### **Gitignore**
A file (.gitignore) that tells Git which files or patterns to ignore. Prevents tracking of build files, credentials, or OS-specific files.

**Example .gitignore:**
```
node_modules/
*.log
.env
.DS_Store
```

## H

### **Hash (SHA-1)**
A 40-character unique identifier for each commit. Like a fingerprint for your commit.

Example: `a3f5c8b9d2e1f4a7b6c3d8e9f1a2b4c5d7e8f9a0`

### **HEAD**
A pointer to the current commit you're viewing. Usually points to the tip of a branch.

- `HEAD` = Current commit
- `HEAD~1` = Previous commit  
- `HEAD~2` = Two commits back
- `HEAD^` = Parent commit (same as HEAD~1)

### **Hook**
Scripts that Git executes before or after events like commit, push, or receive. Used for automation and enforcing policies.

## I

### **Index**
Another name for the staging area. The place where Git stores changes that will go into the next commit.

### **Init**
Initializes a new Git repository by creating a .git folder.
```bash
git init
```

## L

### **Log**
Shows the commit history. Your project's timeline.
```bash
git log --oneline --graph
```

## M

### **Merge**
Combining changes from different branches. Creates a new commit with two parents.

**Three-way merge visualization:**
```
      feature
     ╭──●──●──╮
    ╱            ╲ (merge commit)
main──●──●───────●
```

### **Merge Conflict**
When Git cannot automatically resolve differences between branches. Requires manual intervention.

## O

### **Origin**
The default name for your remote repository. It's where you cloned from or where you push to.

## P

### **Parent**
The commit(s) that came directly before a commit. Most commits have one parent; merge commits have two.

### **Pull**
Fetches from a remote and immediately merges. Equivalent to `git fetch` + `git merge`.
```bash
git pull origin main
```

### **Pull Request (PR)**
A GitHub/GitLab feature to propose changes from your branch/fork to be merged into another branch. Includes code review features.

### **Push**
Uploads your commits to a remote repository.
```bash
git push origin main
```

## R

### **Rebase**
Rewrites commit history by moving commits to a new base. Creates a linear history but changes commit hashes.

**Before rebase:**
```
      feature
     ╭──●──●
main──●──●──●
```

**After rebase:**
```
main──●──●──●
              ╲
       feature ●──●
```

### **Reflog**
Reference log that tracks where HEAD and branch references have been. Your safety net for recovering lost commits.
```bash
git reflog
```

### **Remote**
A repository hosted elsewhere (GitHub, GitLab, another computer). You can have multiple remotes.

### **Repository (Repo)**
A directory tracked by Git, containing all your project files and the entire history.

### **Reset**
Moves the current branch to a different commit. Can be soft (keep changes), mixed (unstage changes), or hard (discard changes).

### **Revert**
Creates a new commit that undoes the changes from a previous commit. Safe for public branches.

## S

### **SHA-1**
Secure Hash Algorithm 1. Used to generate unique identifiers for commits.

### **Staging Area**
The intermediate area between your working directory and repository. Where you prepare your next commit.

### **Stash**
Temporarily shelves changes so you can work on something else. Like putting your work in a drawer.
```bash
git stash
git stash pop
```

### **Submodule**
A Git repository embedded inside another Git repository. Used for including external dependencies.

## T

### **Tag**
A reference to a specific commit, typically used for releases.
```bash
git tag v1.0.0
```

### **Tracking Branch**
A local branch that has a direct relationship with a remote branch.

### **Tree**
Git's representation of a directory structure at a specific commit.

## U

### **Upstream**
1. The original repository you forked from
2. The remote branch a local branch is tracking

## W

### **Working Directory (Working Tree)**
The actual files you see and edit in your project folder. One of Git's three main areas.

### **Worktree**
Allows multiple working directories attached to the same repository. Useful for working on multiple branches simultaneously.

---

## Common Workflows Terminology

### **Feature Branch Workflow**
Creating separate branches for each feature, then merging back to main.

### **Gitflow**
A branching model with specific branches for features, releases, and hotfixes.

### **GitHub Flow**
A simpler workflow: create branch, add commits, open PR, review, merge.

### **Continuous Integration (CI)**
Automatically testing and building code when commits are pushed.

### **Continuous Deployment (CD)**
Automatically deploying code to production after passing tests.

---

## Quick Concept Relationships

```
Working Directory → (git add) → Staging Area → (git commit) → Repository

Local Repository → (git push) → Remote Repository
Remote Repository → (git pull) → Local Repository

Branch + Branch → (git merge) → Merge Commit
Commits → (git rebase) → New Linear History
```

---

💡 **Tip**: Don't try to memorize everything at once. Learn terms as you encounter them in practice!
