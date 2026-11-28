---
name: user_dictation_spellings
description: Tiran often dictates; names arrive misspelled by speech-to-text ("Karuka" = Caruca, "Quokka" = Koala, "Naivella"/"naive llama" = naive LLM, "Herder" = Herdr, "patch" = PaSh, "ista" = ISSTA, "ASC" = ATC); always write the correct spelling
metadata:
  type: user
---

Tiran dictates many messages, so project names arrive as speech-to-text guesses. Seen in his messages: "Karuka"
for **Caruca** (he corrected it himself on 2026-11-26: "Karuka is spelled with a C. Caruca"), "Quokka" for
**Koala**, "Naivella LLM" for **naive LLM**, "Herder" for **Herdr**, "patch compiler" for **PaSh compiler**,
"ista" for **ISSTA**, "ASC" for **USENIX ATC**, "Northern Theological Engineers" for Morton Thiokol engineers
(Tufte's Challenger example).

**How to apply:** read through the misspelling to the project name, and always write the correct spelling in
documents, code and replies; never copy the dictated form into a report.

**Shared copy (task 023, 2026-11-28):** this note is kept in both `caruca_v2/memory/` and `caruca-naive-llm/memory/`. The newer edit wins; copy it to the other repo. `memory/check_shared.sh` lists the shared files and diffs them against the sibling checkout.
