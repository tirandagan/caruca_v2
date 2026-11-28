---
name: project_naive_llm_repo_split
description: DONE 2026-11-28 (task 023) - the naive-LLM experiment lives in the private repo tirandagan/caruca-naive-llm at ~/dev/stevens/caruca-naive-llm (Mac) / ~/stevens/caruca-naive-llm (WSL); caruca_v2 keeps the LLM-as-pipeline-substitute work, tagged pre-naive-split at cddf39f; how the two repos relate (shared notes, link suffixes, task numbers)
metadata:
  type: project
---

**Decision (Tiran, 2026-11-24), executed 2026-11-28.** The naive-LLM experiment (the naive Claude Code arm:
`naive_llm_caruca/`, tasks 016-022, its memory, the video project, the PaSh executions and reports, a copy of
the six skills) moved out of `caruca_v2` into the **private** repo `tirandagan/caruca-naive-llm`, checked out
at `~/dev/stevens/caruca-naive-llm` (Mac) and `~/stevens/caruca-naive-llm` (WSL PC). `caruca_v2` (public)
keeps the LLM-as-a-substitute-for-the-pipeline work and is parked at its 2026-10-13 pipeline state.

**Facts of the move (task 023 section 13):**
- `caruca_v2` tag `pre-naive-split` = `cddf39f`, the last commit with the naive files; removal commit
  `ac8f431`. The history was extracted with `git filter-repo` (82 of 117 commits), so `git log`/`blame` work in
  the new repo. The new repo's first commits: `6f83a2c` (extraction), `a1c0955`, `c9708bf`, `d8b3d9c`,
  `003912f`, `ccc4660`.
- `naive_llm_caruca/` is **kept as a subfolder** of the new repo, so every path quoted anywhere is unchanged
  with the new root; eleven scripts that walk up to the repo root still work.
- The task-018 scorer's two `caruca_v2` modules are vendored in `naive_llm_caruca/scoring/caruca_v2_vendored/`
  (frozen at `cddf39f`); the new repo has no code dependency on `caruca_v2`.
- **Shared memory notes**: 30 notes (those ending with a "Shared copy" paragraph), `DESIGN.md`,
  `.impeccable/design.json`, `memory/check_shared.sh` and this note exist in both repos, byte-identical; the
  newer edit wins and is copied to the other; `memory/check_shared.sh` diffs them against the sibling checkout.
- **Cross-repo links**: `[[name]] (in caruca_v2)` = a note living only in caruca_v2; `[[name]] (in
  caruca-naive-llm)` = only in the naive repo. Both suffixes appear in both copies of a shared note.
- **Task numbers**: both repos hold 016-024; the naive repo continues at **025**, `caruca_v2` at **101**.
- Links from either repo to documents in the other are GitHub permalinks (`blob/cddf39f…` from the naive
  repo; `blob/pre-naive-split/…` from `caruca_v2`), never relative paths. The two repos share nothing on disk;
  v1's checkout, PaSh's clone and the Lima VMs are outside both.
- A one-file stub `caruca_v2/naive_llm_caruca/README.md` points at the new repo and the tag.
- The `pash` VM's launchers under `~/t024/` were re-pointed to the new path (`.pre-split.bak` copies kept);
  `step4.sh` and `redo_ws.sh` are marked RECORD ONLY; `PATH_NOTE.txt` sits beside the two manifests.
- The new repo has a top-level `analyses_and_reports/` (Tiran, 2026-11-28): dated copies of every finished
  PDF made by `publish.sh`, a catalogue newest first marking current and superseded documents.
- Tiran invites Greenberg and Eiers as collaborators on the private repo (decision 11 changed 2026-11-28).
- Pre-existing failures noted during the move, not caused by it: `fig7_campaign/quality/quality.py --table`
  (missing results summary) in both repos; 10 of 230 console tests in `caruca_v2` (v1-in-Lima tests).
- Tiran's auto-commit tooling commits and pushes in both folders on its own (seen 2026-11-28 08:19 and
  08:31, generic messages); expect it when leaving a tree half-edited.

**Why:** the naive folder was 226 MB of the repo's tracked content and its concerns (runs, PaSh, reports for
the co-authors) differ in purpose from the pipeline rebuild `caruca_v2` was created for; Tiran wants each to
develop alone.

**How to apply:** work on the naive experiment from `~/dev/stevens/caruca-naive-llm` (its own `CLAUDE.md`
and memory); never symlink the repos into each other; after editing a shared note run `check_shared.sh` and
copy. Two different things are called "naive": the Claude Code arm (the naive repo) and the v2 pipeline's
`naive-llm` syntax-spec stage option (stays in `caruca_v2`). See [[dev_machine_paths]] for the paths on both
machines, [[caruca_v2_project_overview]] (in caruca_v2) for `caruca_v2`'s own summary, and
[[feedback_single_entry_point]] (in caruca-naive-llm) for why the naive README is the start page.

**Shared copy (task 023, 2026-11-28):** this note is kept in both `caruca_v2/memory/` and `caruca-naive-llm/memory/`. The newer edit wins; copy it to the other repo. `memory/check_shared.sh` lists the shared files and diffs them against the sibling checkout.
