---
name: commit
description: Commit changes with gitmoji format, splitting into atomic commits by topic. Use when the user asks to commit, optionally with a hint for the commit messages.
allowed-tools: Bash(git *)
---

# Gitmoji Commit

Create atomic git commits using the gitmoji convention. Split changes into the smallest logical commits possible — each commit should cover exactly one topic/concern.

## Instructions

1. Run `git status`, `git diff` and `git diff --cached` to understand ALL changes (staged, unstaged and untracked).
2. Do NOT stage files that look like secrets (`.env`, credentials, etc.). Ask the user before staging untracked files that weren't obviously just created as part of the current work.
3. **Group changes by topic.** Analyze every changed/untracked file and group them into the smallest logical commits. Each group should represent a single concern. Examples of separate topics:
   - Configuration vs. source code vs. documentation
   - Different features or bug fixes
   - CI/CD changes vs. app code
   - Model/schema changes vs. UI changes
   - Third-party config (e.g. `.claude/`, `.agents/`, linter configs) vs. app code

   If a single file contains changes for multiple topics, include it in whichever commit it fits best — don't try to split within a file.

4. **For each group**, in a logical order (e.g. foundational changes first):
   1. Unstage everything with `git reset HEAD` (skip on the first group if nothing is staged).
   2. Stage only the files for this group with `git add <specific files>`.
   3. Pick the most appropriate gitmoji from the [table below](#gitmoji).
   4. Write a concise commit message as a single subject line: `GITMOJI Short description`. If the user gave a hint, use it to guide the messages. Focus on the "why", not the "what". Keep it under 72 characters.
   5. Commit with a single-line message, using a HEREDOC:

      ```bash
      git commit -m "$(cat <<'EOF'
      GITMOJI Description here
      EOF
      )"
      ```

5. After all commits, run `git log --oneline -n <number_of_commits>` to show what was created.
6. Show the user a summary of all commits (hashes and messages).

## Rules

- Commit only. Do not push, amend existing commits, or use `--no-verify`.
- Subject line only: no commit body and no trailers.
- Do not add `Co-Authored-By` or "Generated with" lines, even if a template or earlier commit has them.

## Gitmoji

| Gitmoji | Use for                   |
| ------- | ------------------------- |
| ✨      | New feature               |
| 🐛      | Bug fix                   |
| 🩹      | Simple fix                |
| 🔧      | Configuration/settings    |
| 📝      | Documentation             |
| ♻️      | Refactor                  |
| 🎨      | Code style/structure      |
| ⚡️      | Performance               |
| 🔥      | Remove code/files         |
| 🚀      | Deploy                    |
| ✅      | Tests                     |
| 🏗️      | Architecture changes      |
| 💄      | UI/cosmetic               |
| 🔒      | Security                  |
| ⬆️      | Upgrade dependencies      |
| 🚚      | Move/rename files         |
| 💡      | Comments                  |
| 🎉      | Initial commit            |
| 🍱      | Assets                    |
| 🗃️      | Database/model changes    |
| 📱      | Responsive/mobile         |
