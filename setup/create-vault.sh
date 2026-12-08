#!/usr/bin/env bash
# Create your knowledge vault (Mac and Linux)
# Makes your own private copy of the vault template on GitHub
# and downloads it to a folder on this computer.

TEMPLATE="tsdigital/vault-template"

echo "============================================================"
echo "  Create your knowledge vault"
echo "============================================================"
echo

# ---- Check the tools are installed ----
if ! command -v git >/dev/null 2>&1; then
  echo "Git isn't installed yet. In Terminal run:  xcode-select --install"
  echo "then run this again."
  exit 1
fi
if ! command -v gh >/dev/null 2>&1; then
  echo "The GitHub CLI isn't installed yet. Download it from https://cli.github.com"
  echo "(or run: brew install gh), then open a new Terminal window and run this again."
  exit 1
fi

# ---- Make sure you're signed in to GitHub ----
if ! gh auth status >/dev/null 2>&1; then
  echo "You need to sign in to GitHub first. A browser window will open."
  echo "When asked, answer Yes to \"Authenticate Git with your GitHub credentials\"."
  echo
  gh auth login --hostname github.com --git-protocol https --web
fi
GHUSER="$(gh api user --jq .login 2>/dev/null)"
if [ -z "$GHUSER" ]; then
  echo "Couldn't sign in to GitHub. Run \"gh auth login\" yourself, then run this again."
  exit 1
fi
echo "Signed in to GitHub as $GHUSER."
echo

# ---- Ask where to put the vault ----
while true; do
  read -r -p "Folder to keep your vault in [~/Vaults]: " VAULTDIR
  VAULTDIR="${VAULTDIR:-$HOME/Vaults}"
  VAULTDIR="${VAULTDIR/#\~/$HOME}"
  VAULTDIR="${VAULTDIR%/}"
  case "$VAULTDIR" in
    *OneDrive*|*Dropbox*|*iCloud*|*"Mobile Documents"*)
      echo
      echo "That folder is inside a cloud-sync service. Cloud sync and Git"
      echo "fight over the same files, so please choose a different folder."
      echo
      continue ;;
  esac
  if mkdir -p "$VAULTDIR" 2>/dev/null; then break; fi
  echo "Could not create that folder. Try another location."
done

# ---- Ask for the repo name ----
while true; do
  echo
  read -r -p "Name for your new vault [my-vault]: " REPO
  REPO="${REPO:-my-vault}"
  REPO="${REPO// /-}"
  if [ -e "$VAULTDIR/$REPO" ]; then
    echo "A folder called $REPO already exists in $VAULTDIR. Pick another name."
    continue
  fi
  if gh repo view "$GHUSER/$REPO" >/dev/null 2>&1; then
    echo "You already have a GitHub repo called $REPO. Pick another name."
    continue
  fi
  break
done

# ---- Create and download ----
echo
echo "Creating github.com/$GHUSER/$REPO from the template..."
cd "$VAULTDIR" || exit 1
if ! gh repo create "$REPO" --template "$TEMPLATE" --private --clone; then
  echo
  echo "GitHub couldn't create the vault. Check your internet connection and"
  echo "that the template https://github.com/$TEMPLATE opens in your browser,"
  echo "then run this again."
  exit 1
fi

# GitHub can take a few seconds to copy the template; fetch again if needed
if [ ! -f "$REPO/00-Start Here.md" ]; then
  echo "Waiting for GitHub to finish copying the template..."
  sleep 8
  git -C "$REPO" pull origin main
fi

if [ ! -f "$VAULTDIR/$REPO/00-Start Here.md" ]; then
  echo
  echo "Your vault was created on GitHub but the download looks empty."
  echo "Wait a minute, then run:"
  echo "    cd \"$VAULTDIR/$REPO\" && git pull origin main"
  exit 1
fi

echo
echo "============================================================"
echo "  Done! Your vault is ready."
echo "============================================================"
echo
echo "  On this computer:  $VAULTDIR/$REPO"
echo "  On GitHub:         https://github.com/$GHUSER/$REPO"
echo
echo "Next: open Obsidian, choose \"Open folder as vault\", and pick"
echo "$VAULTDIR/$REPO. Then continue with Step 2 of the handout."
echo
read -r -p "Open the vault folder now? [Y/n] " OPEN
case "$OPEN" in
  [nN]*) ;;
  *) if command -v open >/dev/null 2>&1; then open "$VAULTDIR/$REPO"; fi ;;
esac
