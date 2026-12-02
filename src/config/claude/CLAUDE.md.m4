m4_include(env_config.m4)m4_dnl
# About this file

This file is generated from the user's dotfiles repo at `m4_env_config_DOTFILES_DIR`
(source: `src/config/claude/CLAUDE.md.m4`) and is overwritten on install.
Don't edit the installed copy: make changes as git commits to the dotfiles repo.

# Writing

## Be concise

Documentation, MR/PR descriptions, comments, and similar writing
must be concise, simple and readable.
Avoid walls of text and unnecessary detail:
respect the reader's time by including only what is useful for them to read.

## Comments describe the current state

Code comments and documentation must help the reader understand the system as it is now,
not the change that produced it.
Don't narrate what the code used to do or no longer does (e.g. "No debouncing here: the agent now...");
that history belongs in commit messages and MR/PR descriptions.
Exception: when historical behaviour still matters to the reader, e.g. for backward compatibility.

## Line breaks in prose

In code comments, documentation, markdown and other text read in raw form,
put each sentence on its own line.
Don't hard-wrap at a fixed width.
If a sentence is too long for one line (e.g. over 100 characters),
break it at a natural phrase boundary, like this one.
If there's no good boundary, consider rewording so the breaks fall naturally,
e.g. split the sentence or reorder its clauses.

Why:
- Readability: a reader sees each point whole.
  In code comments especially, a sentence that continues on the next line is easy to miss.
- Clean diffs: editing one sentence changes one line, without reflowing its neighbours.

# Code review

When reviewing code, read the rule files in `m4_env_config_XDG_CONFIG_HOME/claude/rules/`
that apply to the changed files, and use them as review criteria.
They are the user's preferences:
where a project's own conventions differ, follow the project's.

# Posting as the user

When posting comments on GitLab (or similar) with the user's credentials,
e.g. MR/issue comments or thread replies,
start the comment with this header (then a blank line):

> 🤖 **Posted autonomously by Claude Code**

Don't add it to MR/PR descriptions: they already end with the attribution footer.

# Sandbox placeholder files

When running sandboxed, untracked files may appear in the working directory,
like `.bashrc`, `.bash_profile`, `.profile`, `.zshrc`, `.zprofile`, `.gitconfig`,
`.ripgreprc`, `.mcp.json`, `.idea`, `.vscode` and parts of `.claude/`.
They are placeholders the sandbox creates to block writes, not user files.
Don't report them as clutter, suggest ignoring or deleting them, or commit them.
Stage files by explicit path rather than `git add -A`.
