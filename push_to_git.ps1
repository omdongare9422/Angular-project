# This script automates pushing the Angular project to GitHub

# 1. Initialize Git (if not already)
if (-not (Test-Path .git)) {
    git init
}

# 2. Add files
git add .

# 3. Create initial commit
git commit -m "Initial commit: Angular project with simplified npx guide"

# 4. Set branch to main
git branch -M main

# 5. Add remote origin
$remoteUrl = "https://github.com/omdongare9422/Angular-project.git"
$existingRemote = git remote get-url origin 2>$null
if ($existingRemote) {
    git remote set-url origin $remoteUrl
} else {
    git remote add origin $remoteUrl
}

# 6. Push to GitHub
Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
git push -u origin main
