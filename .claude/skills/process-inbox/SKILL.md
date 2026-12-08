---
name: process-inbox
description: Turn everything in the vault's 00-Inbox (class transcripts, readings, assignments, interview notes) into short, linked notes following the vault's CLAUDE.md rules, then move the originals to 00-Inbox/Processed. Use when the student says "process my inbox", "atomize my inbox", "turn my inbox into notes", or runs /process-inbox.
---

# Process inbox

You are turning a student's raw course material into organized notes in their knowledge vault. Many students have no technical background: keep updates short and plain, and never ask them to edit files themselves.

## 0. Check you can reach the vault

You need to read and write the vault folder (the one containing `00-Start Here.md`, `CLAUDE.md` and `00-Inbox/`).

- In Claude Code: the student should have started `claude` inside their vault folder.
- In the Claude desktop app: the vault folder must be connected to this task.
- If you can't find `CLAUDE.md`, stop and tell the student how to connect the folder.

Read `CLAUDE.md` first. Its rules decide what notes to make, where they go and how they're written. Follow it exactly.

## 1. See what's waiting

List the files directly inside `00-Inbox/`. Ignore `.gitkeep`, `README.md` and the `Processed/` folder.

- If it's empty, say so, remind the student what they can drop in (transcripts `.txt`/`.vtt`/`.md`, readings and papers `.pdf`, Word `.docx`), and stop.
- Otherwise tell them how many files you found and start. Don't ask for confirmation unless there are more than 10 files; then offer to do them in batches.

## 2. Process each file

For each file:

1. Read it. If you can't read the format (audio, video, images, password-protected files), leave it in `00-Inbox/` and note why.
2. Work out which course, term or venture it belongs to from its content and file name. If it's unclear and the student is present, ask one short question; if they don't know, follow CLAUDE.md's `needs-review` rule.
3. Create the notes CLAUDE.md describes for that kind of input, starting from the templates in `90-Templates/`.
4. Before creating a concept note, search `40-Concepts/` (titles and aliases). Add links to an existing note instead of duplicating it.
5. Link every new note to at least one course, venture or concept note.
6. Move the original into `00-Inbox/Processed/` (create it if needed).
7. Append one line to `00-Inbox/Processed/_log.md`: today's date (YYYY-MM-DD), the original file name, and the notes you created as `[[links]]`.

Never delete files. Never edit `90-Templates/`, `.github/`, `.obsidian/`, `CLAUDE.md`, or notes whose titles start with `EXAMPLE`.

## 3. Finish

1. Save to GitHub:
   - If you can run Git: `git add -A`, `git commit -m "Process inbox: <date>"`, `git push`.
   - Otherwise, tell the student to run **Git: Commit-and-sync** in Obsidian (Ctrl+P on Windows, Cmd+P on Mac).
2. Give a short summary: files processed, notes created (as a list of links), anything left in the inbox and why, and any notes marked `needs-review`.
3. Suggest one thing to look at in Obsidian, e.g. a concept note that now links across two courses.
