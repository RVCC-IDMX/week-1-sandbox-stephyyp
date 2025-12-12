# Submitting a card to its branch

This file documents usage for `scripts/submit-card.ps1` (Windows PowerShell) which stages, commits and pushes only files inside a given card directory to a branch that matches the directory name.

Usage

From the repository root:

    .\scripts\submit-card.ps1 -CardDir "card3"

What the script does

- Verifies the current folder is a git repository
- Requires there be no staged changes before running (this prevents mixing unrelated staged work)
- Stages files under the given directory only (e.g., `card3`)
- Creates or checks out a branch named after the directory (e.g., `card3`)
- Commits and pushes the branch to `origin`
- If GitHub CLI (`gh`) is installed and authenticated, it will attempt to create a pull request

Safety notes

- Clear or stash any staged changes before running the script.
- The script uses the directory name as the branch name; keep the folder names following your branch naming convention.
- If there are no changes under the card directory, the script prints "No changes to commit" and exits.

Manual equivalent

1. git checkout -b card3
2. git add card3
3. git commit -m "Add card3 changes"
4. git push -u origin card3

If you'd like, I can also help add a README section or a GitHub Action to automate or validate submissions—tell me which you'd prefer.