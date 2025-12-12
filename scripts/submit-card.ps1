<#
submit-card.ps1
PowerShell helper to stage/commit/push only files in a card directory and push to a branch matching the directory name.
Usage:
  .\scripts\submit-card.ps1 -CardDir "card3"
  .\scripts\submit-card.ps1 -CardDir "card3\"   # trailing slash OK

Behavior:
- Ensures you're inside a git repo
- Requires no staged changes before running (safer)
- Stages files inside the provided card directory only
- If there are staged files not part of the card, the script aborts
- Creates or checks out a branch named after the card directory (e.g., "card3")
- Commits and pushes to origin, and, if GitHub CLI `gh` is available, offers to create a PR
#>

param(
    [Parameter(Mandatory=$true)]
    [string]$CardDir
)

# normalize path
$CardDir = $CardDir.TrimEnd('\','/')

# verify git repository
$null = git rev-parse --show-toplevel 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Error "This is not a git repository. Run this script from inside the repository.";
    exit 1
}

# work from repo root to keep paths consistent
$gitRoot = git rev-parse --show-toplevel
Set-Location $gitRoot

if (-not (Test-Path $CardDir)) {
    Write-Error "Directory '$CardDir' not found relative to repo root ($gitRoot)."
    exit 1
}

# ensure no staged changes already present (to avoid mixing unrelated staged changes)
$stagedBefore = git diff --cached --name-only
if ($stagedBefore) {
    Write-Error "Please clear any staged changes before running this script. Staged files detected:\n$stagedBefore"
    exit 1
}

# stage only files under the card dir
git add -- "$CardDir" 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Error "git add failed. Make sure the path is correct and contains files to add."
    exit 1
}

# check what's staged
$staged = git diff --cached --name-only
if (-not $staged) {
    Write-Output "No changes to commit for '$CardDir'. Nothing staged."
    exit 0
}

# verify staged files are all under the card dir
$stagedArray = $staged -split "`n" | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne "" }
$notUnderCard = $stagedArray | Where-Object { -not ($_.StartsWith($CardDir + '/' ) -or $_.StartsWith($CardDir + '\\') -or $_ -eq $CardDir) }
if ($notUnderCard) {
    Write-Error "Staged files exist outside of the requested card directory. Aborting. Files:\n$($notUnderCard -join "`n")"
    # clean up staged changes we added
    git reset -- "$CardDir" | Out-Null
    exit 1
}

# branch name: use the directory name (last segment)
$branch = Split-Path $CardDir -Leaf

# create or checkout branch
$exists = git rev-parse --verify --quiet "$branch"
if ($LASTEXITCODE -eq 0) {
    git checkout "$branch"
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to checkout existing branch '$branch'."
        # unstage
        git reset -- "$CardDir" | Out-Null
        exit 1
    }
} else {
    git checkout -b "$branch"
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to create branch '$branch'."
        git reset -- "$CardDir" | Out-Null
        exit 1
    }
}

# commit
$commitMessage = "Update $branch: changes to $CardDir ($(Get-Date -Format yyyy-MM-dd HH:mm))"
git commit -m "$commitMessage"
if ($LASTEXITCODE -ne 0) {
    Write-Error "Commit failed."
    exit 1
}

# push
git push -u origin "$branch"
if ($LASTEXITCODE -ne 0) {
    Write-Error "Push failed. Please check remote and network settings."
    exit 1
}

Write-Output "Pushed branch '$branch' to origin."

# optionally create PR if gh is available
if (Get-Command gh -ErrorAction SilentlyContinue) {
    Write-Output "GitHub CLI (gh) detected. Creating a pull request draft..."
    gh pr create --fill --body "Auto-created PR for $branch containing updates in $CardDir"
    if ($LASTEXITCODE -eq 0) {
        Write-Output "Pull request created/opened in your default browser (if configured)."
    } else {
        Write-Output "Failed to create PR via gh. You can create one manually or inspect the branch on GitHub." 
    }
} else {
    Write-Output "If you want a PR created automatically, install GitHub CLI (gh) and authenticate it. Otherwise create a PR on GitHub for branch '$branch'."
}

exit 0
