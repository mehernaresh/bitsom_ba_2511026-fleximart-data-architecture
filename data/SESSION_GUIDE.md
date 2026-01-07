# 📘 Example GitHub Session for FlexiMart Project

## 1. Create Repository on GitHub
- Go to https://github.com
- Click **New repository**
- Name it: `bitsom_ba_2511026-fleximart-data-architecture`
- Keep it **Public**
- Do not add README or .gitignore (we’ll push ours)
- Click **Create repository**

---

## 2. Initialize Git Locally
Open terminal and navigate to your project folder:

cd path/to/bitsom_ba_2511026-fleximart-data-architecture

Initialize Git:

git init

---

## 3. Connect Local Repo to GitHub
Copy your repo URL from GitHub (HTTPS link). Example:

git remote add origin https://github.com/username/bitsom_ba_2511026-fleximart-data-architecture.git

---

## 4. Add Files
Make sure your project files (`README.md`, `.gitignore`, `part1-database-etl/`, etc.) are inside the folder.

Stage them:

git add .

---

## 5. First Commit
Commit with message:

git commit -m "[Docs] Add root README and .gitignore"

---

## 6. Push to GitHub
Set branch to main and push:

git branch -M main
git push -u origin main

---

## 7. Add More Commits
Whenever you add or update files:

git add .
git commit -m "[Part1] Complete ETL pipeline implementation"
git push

Repeat with other messages:
- [Part1] Add business query solutions
- [Part2] Complete MongoDB operations
- [Part2] Add NoSQL analysis documentation
- [Part3] Add star schema design and warehouse schema
- [Part3] Implement OLAP queries and sample warehouse data
- [Docs] Update root README

---

## 8. Check Status & History
- See what’s changed:  
  git status
- View commit history:  
  git log --oneline

---

## 9. Common Fixes
- If you forgot to add a file:  
  git add filename  
  git commit --amend
- If push fails (first time):  
  git pull origin main --rebase  
  git push

---

✅ Follow this script step‑by‑step and you’ll have a clean GitHub repo with proper commits for your FlexiMart project.
