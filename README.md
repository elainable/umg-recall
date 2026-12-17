# umg-recall

A Claude Code skill that searches every project's memory files with [unit-memory-graph](https://github.com/elainable/unit-memory-graph).

Claude Code keeps memory per project in `~/.claude/projects/<project>/memory/`, and a session loads only its own
`MEMORY.md`. `memory-recall` puts all of them on one lattice, so a memory written in another project is found too.

## Install

```sh
make install      # clones unit-memory-graph, links the skill and umg-recall
make update       # git pull unit-memory-graph
make uninstall
```

| Path | What |
| --- | --- |
| `~/.local/share/unit-memory-graph` | engine (`UMG_HOME` to change) |
| `~/.claude/skills/memory-recall` | the skill, linked to `memory-recall/` |
| `~/.local/bin/umg-recall` | the search command |

Needs `node` and `git`.

## Use

```sh
umg-recall "<query>"                  # every project's memory
umg-recall -d <memory-dir> "<query>"  # only these folders (repeat -d)
umg-recall --gaps                     # memories that look missing
```

```
read 98 names and memories, of 639 memories
0.19 -home-me-Projects-app/build-style | Builds use make, never a bare compiler call.
```

- A line is `similarity <project-dir>/<file> | sentence`, from `~/.claude/projects/<project-dir>/memory/<file>.md`.
- Claude uses the skill on its own at the start of a task; one line in `~/.claude/CLAUDE.md` makes it surer:

```md
At the start of a task, and whenever a topic may already be in memory from another project, use the
`memory-recall` skill to search every project's memory.
```

- The search reads only part of the lattice; when it finds nothing, `grep -ril` the memory folders.

## License

LGPL-3.0-or-later: `COPYING.LESSER`, with the GPL-3.0 it builds on in `COPYING`.
