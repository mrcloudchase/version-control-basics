#!/bin/bash

# Git Learning Practice Environment Setup Script
# This script creates a safe practice repository with sample history

echo "🎓 Git Learning Practice Environment"
echo "===================================="
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored messages
print_info() {
    echo -e "${BLUE}ℹ️  $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠️  $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# Check if Git is installed
if ! command -v git &> /dev/null; then
    print_error "Git is not installed! Please install Git first."
    echo "Visit: https://git-scm.com/downloads"
    exit 1
fi

# Create practice directory
PRACTICE_DIR="git-practice-$(date +%Y%m%d-%H%M%S)"
print_info "Creating practice directory: $PRACTICE_DIR"
mkdir "$PRACTICE_DIR"
cd "$PRACTICE_DIR"

# Initialize repository
print_info "Initializing Git repository..."
git init

# Configure user for this repository only
git config user.name "Practice User"
git config user.email "practice@example.com"

# Create initial content
print_info "Creating sample project structure..."

# Create README
cat > README.md << 'EOF'
# Practice Project

This is a Git practice repository created for learning purposes.

## Project Structure

- `src/` - Source code
- `docs/` - Documentation
- `tests/` - Test files

## Purpose

This repository contains sample files and commit history to practice:
- Basic Git commands
- Branching and merging
- Resolving conflicts
- Viewing history

Happy learning! 🚀
EOF

# Create source files
mkdir src
cat > src/main.js << 'EOF'
// Main application file
function main() {
    console.log('Hello from Git practice!');
    initialize();
    runApp();
}

function initialize() {
    console.log('Initializing...');
}

function runApp() {
    console.log('App is running');
}

main();
EOF

cat > src/utils.js << 'EOF'
// Utility functions
function formatDate(date) {
    return date.toLocaleDateString();
}

function calculateSum(a, b) {
    return a + b;
}

module.exports = { formatDate, calculateSum };
EOF

# Create documentation
mkdir docs
cat > docs/getting-started.md << 'EOF'
# Getting Started

Welcome to the practice project!

## Installation

1. Clone the repository
2. Install dependencies
3. Run the application

## Usage

Run `node src/main.js` to start the application.
EOF

# Create test files
mkdir tests
cat > tests/test.js << 'EOF'
// Test file
const { calculateSum } = require('../src/utils');

function testSum() {
    const result = calculateSum(2, 3);
    console.assert(result === 5, 'Sum test failed');
    console.log('Sum test passed');
}

testSum();
EOF

# Create .gitignore
cat > .gitignore << 'EOF'
# Dependencies
node_modules/

# Logs
*.log

# OS files
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/

# Temporary
*.tmp
temp/
EOF

print_success "Project structure created!"

# Make initial commit
print_info "Creating commit history..."
git add .
git commit -m "Initial commit: Project setup" --date="5 days ago"

# Create some history
print_info "Building sample commit history..."

# Commit 2: Add configuration
cat > config.json << 'EOF'
{
    "appName": "Practice App",
    "version": "1.0.0",
    "debug": false
}
EOF
git add config.json
git commit -m "Add configuration file" --date="4 days ago"

# Commit 3: Update documentation
echo -e "\n## Configuration\n\nEdit \`config.json\` to change settings." >> docs/getting-started.md
git add docs/getting-started.md
git commit -m "docs: Update getting started guide" --date="3 days ago"

# Commit 4: Add new feature
cat > src/feature.js << 'EOF'
// New feature module
function newFeature() {
    console.log('This is a new feature!');
}

module.exports = { newFeature };
EOF
git add src/feature.js
git commit -m "feat: Add new feature module" --date="2 days ago"

# Commit 5: Bug fix
sed -i.bak 's/console.log/console.info/g' src/main.js && rm src/main.js.bak
git add src/main.js
git commit -m "fix: Change log level in main.js" --date="1 day ago"

# Create branches
print_info "Creating sample branches..."

# Feature branch
git checkout -b feature/user-auth
cat > src/auth.js << 'EOF'
// Authentication module
function login(username, password) {
    // TODO: Implement actual authentication
    return username === 'admin' && password === 'secret';
}

function logout() {
    console.log('User logged out');
}

module.exports = { login, logout };
EOF
git add src/auth.js
git commit -m "feat: Add authentication module"

# Bugfix branch
git checkout main
git checkout -b bugfix/calculation-error
sed -i.bak 's/return a + b/return Number(a) + Number(b)/' src/utils.js && rm src/utils.js.bak
git add src/utils.js
git commit -m "fix: Ensure numbers in calculateSum"

# Experimental branch
git checkout main
git checkout -b experimental/new-architecture
echo -e "\n## New Architecture\n\nExperimental changes for v2.0" >> README.md
git add README.md
git commit -m "docs: Add notes about new architecture"

# Return to main
git checkout main

# Create a tag
git tag -a v1.0.0 -m "Version 1.0.0 - Initial release" HEAD~2

# Create stash example
echo "// Temporary work in progress" >> src/main.js
git stash save "WIP: Unfinished changes"

print_success "Sample repository created successfully!"

# Print summary
echo ""
echo "======================================"
echo -e "${GREEN}📊 Repository Summary${NC}"
echo "======================================"
echo ""
print_info "Location: $(pwd)"
print_info "Commits: $(git rev-list --count HEAD)"
print_info "Branches: $(git branch -a | wc -l | tr -d ' ')"
print_info "Tags: $(git tag | wc -l | tr -d ' ')"
print_info "Stashes: $(git stash list | wc -l | tr -d ' ')"

echo ""
echo "======================================"
echo -e "${YELLOW}🎯 Practice Suggestions${NC}"
echo "======================================"
echo ""
echo "Try these commands to explore:"
echo ""
echo "  ${BLUE}Basic Commands:${NC}"
echo "    git status              # Check repository state"
echo "    git log --oneline       # View commit history"
echo "    git diff                # See changes"
echo ""
echo "  ${BLUE}Branches:${NC}"
echo "    git branch              # List branches"
echo "    git checkout feature/user-auth  # Switch branches"
echo "    git log --graph --all   # Visualize branches"
echo ""
echo "  ${BLUE}History Exploration:${NC}"
echo "    git blame src/main.js   # See who changed what"
echo "    git show v1.0.0         # Inspect the tag"
echo "    git reflog              # See all actions"
echo ""
echo "  ${BLUE}Stash:${NC}"
echo "    git stash list          # See stashed changes"
echo "    git stash pop           # Apply stashed changes"
echo ""
echo "  ${BLUE}Merging:${NC}"
echo "    git merge feature/user-auth  # Try merging"
echo ""
echo "======================================"
print_success "Happy practicing! 🚀"
echo ""
print_warning "This is a practice repository - feel free to experiment!"
print_warning "To start over, simply run this script again."
