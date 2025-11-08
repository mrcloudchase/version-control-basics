# 🧠 Module 2: Git Fundamentals

## The Three States of Git (Most Important Concept!)

Git manages files in three main states. Understanding these is **crucial** for mastering Git.

### 📊 Visual Representation

```
┌─────────────────────────────────────────────────────────────┐
│                     Your Computer                           │
│                                                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────────┐ │
│  │              │  │              │  │                  │ │
│  │   WORKING    │  │   STAGING    │  │   REPOSITORY     │ │
│  │   DIRECTORY  │  │     AREA     │  │    (History)     │ │
│  │              │  │              │  │                  │ │
│  │   (Edit)     │──│   (Prepare)  │──│    (Save)        │ │
│  │              │  │              │  │                  │ │
│  └──────────────┘  └──────────────┘  └──────────────────┘ │
│       │                   │                    │           │
│       │ git add ────────> │                    │           │
│       │                   │ git commit ──────> │           │
│       │ <──────────── git checkout/restore     │           │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

## 1️⃣ Working Directory

**What it is**: Your project folder where you actually work on files.

```
my-project/
├── index.html     ← You edit these directly
├── style.css      ← These are your working files
└── script.js      ← Changes happen here first
```

**Status**: Modified (but Git hasn't saved them yet)

## 2️⃣ Staging Area (Index)

**What it is**: A preparation area where you organize what changes to save.

Think of it like a **shopping cart**:
```
🛍️ Shopping Cart (Staging Area)
├── ✅ index.html (ready to purchase/commit)
├── ✅ style.css (ready to purchase/commit)
└── ❌ script.js (not added to cart yet)
```

**Why it exists**: Lets you choose exactly what to include in your next save point.

## 3️⃣ Repository (.git folder)

**What it is**: The database storing all your project's history.

```
Repository Timeline:
●──────●──────●──────●──────●
│      │      │      │      │
v1.0   v1.1   v1.2   v1.3   HEAD (current)
```

## 🎯 The Basic Git Workflow

### Visual Flow

```
1. MODIFY          2. STAGE           3. COMMIT
   files     ───>   changes    ───>   to history
   
   📝 Edit    →    📦 Package   →    💾 Save
```

### Real Example

```bash
# 1. Check current status
git status

# Output shows:
# 🔴 Red files = Modified but not staged
# 🟢 Green files = Staged and ready to commit

# 2. Stage specific changes
git add index.html style.css

# 3. Commit with message
git commit -m "Added homepage styling"
```

## 🔍 Understanding Git Objects

### What's a Commit?

A commit is like a **snapshot** of your entire project at a moment in time.

```
┌─────────────────────────────┐
│         Commit #3           │
│                             │
│ ID: abc123...               │
│ Author: You                 │
│ Date: Nov 8, 2024          │
│ Message: "Fixed bug"        │
│                             │
│ Parent: Commit #2           │
│ Changes:                    │
│  - Fixed login.js line 42  │
└─────────────────────────────┘
         ↓ Points to
┌─────────────────────────────┐
│         Commit #2           │
│           ...               │
└─────────────────────────────┘
```

### Commit Anatomy

Every commit contains:

1. **Unique ID** (SHA-1 hash): `a3f5c8b9d2e1f4a7b6c3d8e9f1a2b4c5d7e8f9a0`
2. **Author**: Who made the change
3. **Timestamp**: When it was made
4. **Message**: Why it was made
5. **Parent**: Previous commit(s)
6. **Tree**: Snapshot of all files

## 📦 What's a Repository?

A repository (or "repo") is your project folder + Git tracking.

### Local Repository Structure

```
my-project/
├── .git/              ← Git's database (don't touch!)
│   ├── objects/       ← All your commits & files
│   ├── refs/          ← Branch pointers
│   ├── HEAD           ← Current position pointer
│   └── config         ← Repository settings
│
├── src/               ← Your actual project files
├── README.md
└── .gitignore        ← Files Git should ignore
```

## 🎮 Practice Exercises

### Exercise 1: Explore the Three States

```bash
# Create a new repository
mkdir three-states-demo
cd three-states-demo
git init

# Create a file (WORKING DIRECTORY)
echo "Hello Git" > file.txt
git status  # Shows: untracked file

# Stage the file (STAGING AREA)
git add file.txt
git status  # Shows: changes to be committed

# Commit the file (REPOSITORY)
git commit -m "Initial commit"
git status  # Shows: nothing to commit

# Modify the file again
echo "Hello World" >> file.txt
git status  # Shows: modified file

# See the difference
git diff  # Shows what changed
```

### Exercise 2: Selective Staging

```bash
# Create multiple files
echo "Page 1" > page1.txt
echo "Page 2" > page2.txt
echo "Page 3" > page3.txt

# Stage only some files
git add page1.txt page3.txt
git status

# Notice page2.txt is NOT staged
# Commit only the staged files
git commit -m "Added pages 1 and 3"

# page2.txt is still untracked!
```

## 🎯 Visual Summary: File Lifecycle

```
                    [UNTRACKED]
                         │
                    git add ↓
                         │
              ┌──────────┴──────────┐
              ↓                     │
         [UNMODIFIED] ────────> [MODIFIED]
              ↑                     │
              │                git add ↓
              │                     │
              └──── [STAGED] ←──────┘
                       │
                  git commit
                       ↓
                 [COMMITTED]
```

## 💡 Pro Tips

1. **Stage in logical chunks**: Don't stage everything at once
2. **Check status often**: `git status` is your friend
3. **Review before committing**: `git diff --staged` shows what you're about to commit
4. **Write clear commit messages**: Future you will thank present you

## 🔑 Key Commands Learned

| Command | Purpose | State Affected |
|---------|---------|----------------|
| `git init` | Create new repository | Creates .git folder |
| `git status` | Check file states | None (read-only) |
| `git add` | Stage changes | Working → Staging |
| `git commit` | Save snapshot | Staging → Repository |
| `git diff` | See unstaged changes | None (read-only) |
| `git diff --staged` | See staged changes | None (read-only) |

## 📚 Terms to Remember

| Term | Simple Explanation |
|------|-------------------|
| **Working Directory** | Where you edit files |
| **Staging Area** | Where you prepare commits |
| **Repository** | Where Git stores history |
| **Commit** | A saved snapshot |
| **SHA-1** | Unique commit identifier |
| **HEAD** | Pointer to current commit |

---

✅ **Ready to start using Git?** Continue to [Module 3: Getting Started](03-getting-started.md)
