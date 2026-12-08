# MSTC Journey Vault — Kit

A content-free skeleton for a knowledge vault that models a master's program as **terms → courses → two parallel ventures**, linked through shared concepts. Built for Obsidian + GitHub.

## Create your own copy (fastest)
Windows, in **Command Prompt**:
```
curl -fsSL -o "%TEMP%\create-vault.bat" https://raw.githubusercontent.com/tsdigital/vault-template/main/setup/create-vault.bat && "%TEMP%\create-vault.bat"
```
Mac, in **Terminal**:
```
bash <(curl -fsSL https://raw.githubusercontent.com/tsdigital/vault-template/main/setup/create-vault.sh)
```
The script asks where to keep your vault and what to call it, then creates your private copy on GitHub and downloads it. Needs Git and the GitHub CLI installed.

## Use it
1. Copy this folder into your local Git repo (or unzip it there and commit).
2. In Obsidian: **Open folder as vault**.
3. Install community plugins: **Dataview** (dashboards) and **Obsidian Git** (auto commit/push).
4. Open `00-Start Here.md`.
5. Replace every `{{placeholder}}` and note marked **EXAMPLE**. Rename `Team Venture` / `Solo Venture` folders to your venture names (Obsidian updates links when you rename inside the app).

## Personalize it with Claude
The `vault-setup` skill asks about your program, terms, courses and ventures, then renames the placeholder folders, fills in your notes and fixes every link for you.
- **Claude Code:** open a terminal in this folder, run `claude`, then type `/vault-setup`.
- **Claude desktop app:** upload `vault-setup.zip` under **Customize → Skills**, connect this folder to a task, and say "Set up my vault".

The skill lives in `.claude/skills/vault-setup/SKILL.md`.

## Turn your inbox into notes
Drop raw material into `00-Inbox`, then ask Claude to process it. The `process-inbox` skill follows the rules in `CLAUDE.md`.
- **Claude Code:** run `claude` in this folder, then type `/process-inbox`.
- **Claude desktop app:** upload `process-inbox.zip` under **Customize → Skills**, connect this folder, and say "Process my inbox".

## Nightly atomizing (optional)
Drop raw material (transcripts `.txt`/`.vtt`/`.md`, readings and papers as `.pdf`, Word `.docx`) into `00-Inbox`. Every night a GitHub Action runs Claude on it, creates linked notes following `CLAUDE.md`, moves the originals to `00-Inbox/Processed`, and logs what it made in `00-Inbox/Processed/_log.md`. Obsidian pulls the new notes the next time it opens.

To turn it on, add one repository secret (**Settings → Secrets and variables → Actions → New repository secret**):
- `ANTHROPIC_API_KEY` — a Claude API key from platform.claude.com (pay per use), **or**
- `CLAUDE_CODE_OAUTH_TOKEN` — a token for your Claude Pro/Max/Team plan, made by running `claude setup-token`

Test it any time: **Actions → Nightly Atomize → Run workflow**. Without a secret, the workflow simply fails and nothing changes. The rules Claude follows are in `CLAUDE.md`; edit them to suit you.

## How notes connect
- **Term** → lists its **Courses**
- **Course** → links the **Concepts** it taught and the venture work it fed
- **Interview** → produces **Insights** → drive **Decisions**
- **Concept** notes are the hub: their backlinks show where an idea was taught and applied

## Before presenting real material
- Replace interviewee and teammate names with roles (e.g. "Local roaster owner").
- Show survey data in aggregate only.
- Leave out grades, peer evaluations, personal assessments, scholarships and recommendation letters.
- Keep videos, audio, zips and copyrighted textbooks out of the repo (`.gitignore` blocks common media).
