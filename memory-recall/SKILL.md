---
name: memory-recall
description: Search Claude Code's memory files across every project with unit-memory-graph. Use at the start of a task, when a topic, preference, tool or project may already be in memory (including memory written in another project's folder), when the loaded MEMORY.md does not cover it, or when the user asks what is remembered or which memories look missing.
license: LGPL-3.0-or-later
---

# Memory recall

Memory files live per project under `~/.claude/projects/<project-dir>/memory/*.md`; only the current project's
`MEMORY.md` is loaded. Memories written in other projects often matter here (the user's identity and
preferences, for one, may live in the memory of a parent folder's project). This skill searches all of them with
unit-memory-graph (elainable/unit-memory-graph, cloned at `~/.local/share/unit-memory-graph`).

## Search

Run `scripts/umg-recall` in this skill's folder (also on PATH as `umg-recall`):

```sh
umg-recall "<query>"                      # every project's memory, as one lattice
umg-recall -d <memory-dir> "<query>"      # only that folder; repeat -d for more
umg-recall --gaps                         # memories that look missing, with the files around each gap
```

A result line is `similarity <project-dir>/<file> | sentence`: the sentence comes from
`~/.claude/projects/<project-dir>/memory/<file>.md`.

## How to use the results

1. Query with the task's own words, a few nouns (project, tool, topic); run two or three queries for a
   broad task.
2. Open the file of every relevant hit and read it whole before acting on it: a hit is one sentence of a
   memory, and its Why and How to apply lines are elsewhere in the file.
3. The search is approximate: it descends the lattice's layers and reads only part of it (about 100 of 640
   sentences, for one user's 69 memory files). When nothing useful comes back, fall back to `grep -ril "<word>" ~/.claude/projects/*/memory/`.
4. Treat memories as what was true when written: check that a file, function or flag a memory names still
   exists before relying on it.

## Writing memories

Nothing changes: one memory per file, frontmatter with `name` and `description`, a line in `MEMORY.md`. The
search reads that format as it is (it skips `MEMORY.md` and orders memories by the first date in each file).

## If it fails

- `memory.js not found`: the clone is missing; clone it to `~/.local/share/unit-memory-graph`, or set
  `UMG_HOME` to where it is.
- It needs `node` on PATH.
