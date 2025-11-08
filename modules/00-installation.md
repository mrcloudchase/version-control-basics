# 📦 Installing Git

## Check if Git is Already Installed

Open your terminal and type:
```bash
git --version
```

If you see a version number (e.g., `git version 2.39.0`), you're all set!

## Installation by Operating System

### 🍎 macOS

**Option 1: Homebrew (Recommended)**
```bash
brew install git
```

**Option 2: Xcode Command Line Tools**
```bash
xcode-select --install
```

### 🐧 Linux

**Ubuntu/Debian:**
```bash
sudo apt update
sudo apt install git
```

**Fedora:**
```bash
sudo dnf install git
```

**Arch:**
```bash
sudo pacman -S git
```

### 🪟 Windows

**Option 1: Git for Windows (Recommended)**
1. Download from [git-scm.com](https://git-scm.com/download/win)
2. Run the installer
3. Use recommended settings for beginners

**Option 2: Windows Package Manager**
```powershell
winget install --id Git.Git -e --source winget
```

## Initial Configuration

After installation, set up your identity:

```bash
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"
```

### Verify Configuration
```bash
git config --list
```

## 🎨 Optional: Better Terminal Experience

### Pretty Git Log
```bash
git config --global alias.lg "log --oneline --graph --decorate --all"
```

### Colorful Output
```bash
git config --global color.ui auto
```

---

✅ **Next Step**: Continue to [Module 1: Understanding Version Control](01-version-control-basics.md)
