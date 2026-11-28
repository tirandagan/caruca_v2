---
name: project-key-people
description: "Who's who on the caruca_v2 research effort — advisors vs. Caruca stakeholders"
metadata: 
  node_type: memory
  type: project
  originSessionId: 982a63c8-a401-4c74-b9c4-8e4fcb3ca530
  modified: 2026-08-29T17:00:00.000Z
---

Tiran Dagan (the user) is a PhD student leading `caruca_v2`. He has two PhD advisors, only one of whom
is connected to Caruca:

- **Prof. Michael Greenberg** (mgreenbe@stevens.edu) — PhD advisor AND the PI/advisor for Caruca itself
  (he's also a co-author on the Caruca white paper, see [[caruca-v2-project-overview]] (in caruca_v2)). Primary point
  of contact for anything Caruca-specific.
- **Prof. William Eiers** (weiers@stevens.edu) — a second PhD advisor to Tiran, but has **no involvement
  in Caruca**. Don't assume he needs to be looped in on Caruca-specific decisions or correspondence.
  His own research background is security/formal-methods, not shell-spec-mining: PhD "Quantitative Access
  Control Policy Analysis and Repair Using Model Counting" (UC Santa Barbara, Sept 2023, advised by Tevfik
  Bultan) — model counting for string/numeric constraints, the ABC2 constraint solver, and **Quacky**, an
  open-source tool for quantifying permissiveness of AWS IAM / Azure access-control policies, plus
  automated policy repair for overly-permissive policies (ICSE/ASE/ISSTA/FSE publications). Full text is
  in this repo: `ai_docs/refs/eiers_dissertation.md` (converted 2026-08-29, all 29 figures/23 tables/24
  algorithm listings extracted to `ai_docs/refs/images/eiers-*.png`; source PDF alongside it at
  `ai_docs/refs/eiers_dissertation.pdf`, originally from
  `/mnt/d/Dropbox/03 Academic/Stevens/06 Readings/William Eiers/Quantitative_Access_Control_Po.pdf` on the
  Dropbox D: drive). This explains why his Aug 2026 guidance on caruca_v2 scope (see
  [[caruca-v2-baseline-scope]] (in caruca_v2)) reads as an outside-domain steer toward rigor/scoping rather than
  shell-spec-mining expertise.

**Why this matters:** don't conflate "Tiran's advisor" with "Caruca stakeholder" — only Greenberg is both.
CLAUDE.md in `~/stevens/caruca_v2` reflects this distinction.

**William Eiers — personal/academic background** (from his dissertation's dedication, acknowledgements,
and CV — the front matter of the thesis PDF above; UCSB, Sept 2023):

- Education: PhD Computer Science, UC Santa Barbara (2023); BS Computer Science, UC Santa Barbara (2017);
  AS Computer Science, American River College, Sacramento (2014).
- PhD advisor: Prof. Tevfik Bultan (UCSB Verification Lab) — mentored Eiers since undergrad research;
  Eiers describes him as "a pillar of guidance, understanding, encouragement, and feedback."
  Committee: Prof. Giovanni Vigna, Prof. Yu Feng.
- Dissertation dedicated to his mother. Family named in acknowledgements: mother Terri, sister Evelyn —
  thanked for "constant love and support." Two cats: Momo and Mia.
- UCSB Verification Lab colleagues/friends thanked: Lucas, Tegan, Baki, Seemanta, Burak, Ganesh, Mara,
  Md, Laboni, Albert, Nicolas, Isaac, Nestan, Miroslav.
- Undergrad mentees (Early Research Scholars Program), also co-authors on his Quacky papers: Ganesh
  Sankaran, Albert Li, Emily O'Mahoney, Ben Prince.

**How to apply:** background/rapport context only — e.g. if Tiran is drafting correspondence to Eiers and
wants a personal touch, or wants to understand his mentorship style/academic lineage. Not relevant to
Caruca-specific technical decisions.

**Greenberg also co-authored the OSDI 2022 PaSh-JIT paper** ("Practically correct, Just-in-Time shell script parallelization"; seen in the citation in PaSh's README, 2026-11-24). So the v1-vs-v2 framing rule covers PaSh too: state PaSh's compiler failures plainly, once, as facts about that version; never "PaSh is the largest source of trouble" ([[feedback-greenberg-report-style]] (in caruca-naive-llm)).

**Shared copy (task 023, 2026-11-28):** this note is kept in both `caruca_v2/memory/` and `caruca-naive-llm/memory/`. The newer edit wins; copy it to the other repo. `memory/check_shared.sh` lists the shared files and diffs them against the sibling checkout.
