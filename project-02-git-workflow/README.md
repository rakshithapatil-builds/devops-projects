# Project 02 - Git Workflow Practice Repo

## Goal
Practice real Git workflow: branches, merge, hotfix, protect main.

## Branches Used
- `main` - Live, stable code
- `feature/add-login` - New feature, takes days
- `hotfix/fix-bug` - Emergency fix, live is broken, fix NOW

## How to run
```bash
git init
git branch -M main
echo "# My Project" > README.md
git add . && git commit -m "Initial commit"

git checkout -b feature/add-login
# make change
git add . && git commit -m "Add login feature"
git checkout main
git merge feature/add-login

git checkout -b hotfix/fix-bug
# fix bug
git add . && git commit -m "Fix bug"
git checkout main
git merge hotfix/fix-bug
