# Repository starter kit

For spinning up a new handover / automation workspace repository
fast, in the same shape as hiroyu-ha/hammy-business-automation
(built 2026-12-01).

## Naming

- Shape: hammy-<line>-automation (example: hammy-business-automation).
- When a line is restarted from scratch, add a version suffix:
  -v2, -v3. Never reuse a name, never rename an existing repo.
- One repository per line. The repository that holds the current
  record is named in that line's START_HERE.md; older repositories
  are frozen, not deleted, and say so in their README.

## When to create

Create the repository when the line actually starts, not before.
An empty repository created "just in case" costs nothing to make
later (about two minutes) and creates a real risk meanwhile: two
similar names get confused, work lands in the wrong one, and the
record splits. On 2026-12-01 a second repository
(hammy-company-automation-hq) was created by mistake next to the
real workspace and had to be frozen untouched for exactly this
reason. The kit below removes the only real benefit of creating
early, which is speed.

## Creation checklist

1. Create the repository (public only when the line's content is
   public-safe by design; otherwise private). Record name, owner,
   URL, visibility, and the initial commit SHA in the new
   repository's ledger/decisions.md.
2. Copy template/ into the repository on a working branch, fill in
   START_HERE.md (top goal, fixed criteria, reading order), and
   push. Never work on main directly.
3. Record the sources (manifest/sources.md): every existing
   repository, Drive folder, and chat that holds originals, with
   references only. No originals, customer data, personal data, or
   credentials in a public repository.
4. Write NEXT_ACTIONS.md from the line's actual open items.
5. If Codex will work in the repository: create the Codex Cloud
   environment for the repository (Settings > Codex Cloud), then
   start tasks in that environment. The environment name equals
   the repository name.
6. Freeze rule for predecessors: when a line moves to a new
   repository, the old one gets one final commit pointing to the
   new one, and is never edited again.
