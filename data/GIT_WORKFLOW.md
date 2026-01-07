# 🚀 GitHub Workflow Cheat Sheet (FlexiMart Project)

## 1. Initial Setup
- Navigate to your project folder:  
  cd path/to/bitsom_ba_2511026-fleximart-data-architecture
- Initialize Git:  
  git init
- Connect to GitHub (replace with your repo URL):  
  git remote add origin https://github.com/username/bitsom_ba_2511026-fleximart-data-architecture.git

---

## 2. First Commit & Push
- Stage all files:  
  git add .
- Commit with message:  
  git commit -m "[Docs] Add root README and .gitignore"
- Push to GitHub:  
  git branch -M main  
  git push -u origin main

---

## 3. Everyday Workflow
Whenever you make changes:
1. Stage changes:  
   git add .
2. Commit with meaningful message:  
   git commit -m "[Part1] Complete ETL pipeline implementation"
3. Push to GitHub:  
   git push

---

## 4. Commit Message Examples
Use these formats:
- [Part1] Complete ETL pipeline implementation
- [Part1] Add business query solutions
- [Part2] Complete MongoDB operations
- [Part2] Add NoSQL analysis documentation
- [Part3] Add star schema design and warehouse schema
- [Part3] Implement OLAP queries and sample warehouse data
- [Docs] Update root README

---

## 5. Checking Status
- See what’s changed:  
  git status
- See commit history:  
  git log --oneline

---

## 6. Common Fixes
- If you forgot to add a file:  
  git add filename  
  git commit --amend
- If push fails (first time):  
  git pull origin main --rebase  
  git push

---

✅ With this cheat sheet, you can confidently manage your repo: initialize, commit, push, and keep history clean.
