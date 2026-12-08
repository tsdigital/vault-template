---
name: vault-setup
description: Personalize a freshly cloned knowledge vault from the vault-template repo. Interviews the student about their program, terms, courses and ventures, then renames the placeholder folders, fills in the term and course notes, and updates links, dashboards and CLAUDE.md. Use when the user says "set up my vault", "personalize my vault", "customize the template", or runs /vault-setup.
---

# Vault setup

You are helping a student personalize their knowledge vault, cloned from the `vault-template` repo. Many students have no technical background: use plain language, never ask them to edit files themselves, and explain anything technical in one short sentence.

## 0. Check you can reach the vault

You must be able to read and write the vault folder (the one containing `00-Start Here.md` and `CLAUDE.md`).

- In Claude Code: the student should have started `claude` inside their vault folder.
- In the Claude desktop app: the vault folder must be connected to this task.
- If you can't find `00-Start Here.md`, stop and tell the student how to connect the folder (above). Don't continue in a chat that can't see their files.

If `00-Start Here.md` no longer contains `{{program name}}`, the vault was already personalized. Ask whether they want to update something specific instead of starting over.

## 1. Interview

Ask in four short rounds, a few questions per round. Use multiple-choice questions where your tools allow it. Offer sensible defaults and let them skip anything ("you can fill this in later").

**Round 1: You and your program**
- What should the vault call you? (first name is fine)
- Program name and class year (e.g. "MSTC 2027")
- How many terms, and what are they called? (e.g. "Summer 2026, Fall 2026, Spring 2027")
- Your time zone (for the nightly note-taking run)

**Round 2: Courses**
- For each term, list your courses (name and course code if they know it). Pasting a list from the program calendar is fine.
- If they don't know yet: keep the placeholder course notes and tell them to run this skill again later.

**Round 3: Ventures**
- How many ventures are you working on: none, one, or two?
- For each venture: its name, team or solo, and a one-sentence description (who has what problem).
- For team ventures: teammates' roles (e.g. "finance lead", "engineer"). Ask whether they want teammates' names or roles in their notes; default to roles.
- Optional: a link to the venture's code repo or website.

**Round 4: Preferences**
- Keep the EXAMPLE notes as a guide, or remove them? (Default: remove, now that they have real names to work with.)
- Notes from the nightly run: short (default, 50–300 words) or detailed (up to 600 words)?

## 2. Confirm the plan

Before changing anything, show a short summary: the folders you'll rename, the notes you'll create or fill in, and anything you'll remove. Ask "Shall I go ahead?" and wait for a yes.

## 3. Apply the changes

Work through these in order. Use `git mv` to rename and move files when Git is available, otherwise a normal move. Only delete files the student agreed to remove.

1. **Ventures.** Rename `30-Projects/Team Venture/` and `30-Projects/Solo Venture/` to the venture names, and rename each `… Venture Home.md` to `<Venture Name> Home.md`.
   - One venture: rename the matching folder and ask before removing the other.
   - No ventures: ask before removing both; keep `30-Projects/` itself.
   - Fill in each home note: name, thesis, team or solo, repo link. Set the `venture` property to a short lowercase slug (e.g. `crackin-coffee`) and use that slug everywhere.
2. **Links and queries.** Search every `.md` file (including `CLAUDE.md`, `README.md`, `00-Start Here.md`, `Program Dashboard.md` and the Dataview queries inside venture home notes) and replace:
   - `[[Team Venture Home]]` / `[[Solo Venture Home]]` with the new home note names
   - folder paths `30-Projects/Team Venture` / `30-Projects/Solo Venture` with the new paths
   - `venture: team` / `venture: solo` with the new slugs
   - the venture labels in the Mermaid journey map in `00-Start Here.md`
3. **Terms.** Rename `Term 1.md` etc. to the term names (e.g. `Summer 2026.md`), fill in `name`, and list that term's courses as links. Add or remove term notes to match the number of terms. Update links to them everywhere.
4. **Courses.** For each course, create a note in `20-Courses/` from `90-Templates/Course.md`, named after the course (e.g. `New Venture Creation.md`), with `term` and `code` filled in, linked from its term note. Remove the placeholder `Course 1A.md`–`Course 3B.md` once real courses replace them; if the student skipped Round 2, leave them.
5. **People.** For each teammate, create a note in `50-People/` from `90-Templates/Person.md`, named by role or by name as they chose, linked to the venture home note.
6. **Start Here.** Replace every `{{placeholder}}` in `00-Start Here.md` with their answers. Update the navigation links to the new term and venture notes.
7. **EXAMPLE notes.** If they chose to remove them, delete the six `EXAMPLE …` notes and remove the lines that link to them (for example in `40-Concepts/Customer Discovery.md`). Leave `Customer Discovery.md` itself.
8. **CLAUDE.md.** Update the folder map with the real venture folder names. If they chose detailed notes, change "about 50–300 words" to "about 100–600 words". Change nothing else in it.
9. **Nightly run time.** In `.github/workflows/nightly-atomize.yml`, change the `cron` hour so the run happens at about 2 AM in their time zone (cron uses UTC), and update the comment beside it. Change nothing else in that file.

Never edit `90-Templates/` or `.obsidian/`.

## 4. Finish

1. Check your work: search the vault for leftover `{{`, `Team Venture`, `Solo Venture`, and links to notes that no longer exist. Fix what you find.
2. Save to GitHub:
   - If you can run Git: `git add -A`, `git commit -m "Personalize vault"`, `git push`.
   - Otherwise, tell the student to run **Git: Commit-and-sync** in Obsidian (Ctrl+P on Windows, Cmd+P on Mac).
3. Give a short summary of what changed. Tell them to open Obsidian, open `00-Start Here`, and look at Graph view to see their program take shape.
4. Remind them: drop class transcripts, readings and assignments into `00-Inbox`, and the nightly run turns them into notes (if they turned it on).
