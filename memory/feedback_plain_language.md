---
name: feedback-plain-language
description: "Explain things in plain language, assume Tiran hasn't read the docs, never use coded shorthand like section numbers or dimension numbers without explaining them"
metadata:
  type: feedback
---

When giving Tiran information, follow these rules:

1. **Assume he has not read the documents** — including ones written moments ago in the same session, and
   including files already in the repo. Do not treat a document's contents as shared context just because
   it exists or because it was just created.
2. **Use very simple language.** Explain everything in basic terms. Spell out what a thing *is* before
   discussing it.
3. **No coded shorthand.** Never refer to something only by a number, label, or section reference and
   assume it lands. This means: no bare "dimension 6," "Q2," "§7.2," "Tier 0," "gap #14," "Phase 3,"
   "the v2-extended profile." If one of those terms is genuinely useful, define it in the same sentence
   the first time it appears, every time.
4. **Be concrete about problems.** When describing a problem or situation, make it unmistakable what is
   actually wrong and why it matters, in ordinary words.
5. **Offer documents for further reading** — point to the relevant file paths at the end, as optional
   depth, rather than assuming he'll go read them to understand the answer.
6. **One word, one meaning — and define every metric with its denominator.** Never reuse a term
   that already has a formal meaning in the project for something else. **"Coverage" is reserved**
   for how much of a command's real-world behaviour a specification reaches — the paper's §4.1/§7.3
   sense and evaluation dimension 3. For anything else say what it actually is: *flag recall*,
   *invocation recall*, *environment agreement*, *recovery*, *configurations attempted*. When
   stating any rate, say what is counted over what, and exclude cases where it is undefined rather
   than scoring them as zero — or as agreement. The same error has run both ways: stage 2 once
   counted undefined cells as zeros (0.185, really 0.208), and stage 4 once scored a field
   missing on both sides as the two sides agreeing (`None == None`). Undefined is neither; leave
   it out of the denominator.

7. **Questions are held to the same standard, and more strictly.** When asking Tiran to decide
   something, never open with a section reference, a lettered sub-question, or a tool name he has
   not been introduced to. Each question must stand on its own: say in plain words what the thing
   is, what is actually being chosen between, and what changes depending on the answer. A question
   is a worse place for shorthand than a statement, because he cannot skip past it — he has to
   answer it.

8. **No compressed or coined technical wording, even when the words are ordinary English.**
   Rules 1-3 cover *project* labels. This one covers everything else: a general computing or
   statistics term used as a shortcut (*degenerate*, *orphan*, *pooled*, *injective*, *null
   hypothesis*), a phrase invented on the spot to name something (*bare `tail`*, *the third
   state*), and a bare flag, filename or field name dropped into a sentence as if it explained
   itself (`--limit 5`, `prompt_user`, `core.micro.f1`). Say the plain thing instead, then give
   the technical name once in parentheses if it is needed later. Write "the list has 49 entries
   but the first 14 are all the same command, so the five that were tested were five copies of
   one test" — not "the sample is degenerate."

**Why:** Tiran asked for this explicitly on 2026-08-29, right after two exchanges where the shorthand
failed. He had to ask "what is dimension 6?" and then "I don't understand your statement about 3,456
versus 3,130" — both times because a numbered item from a project document and a set of raw measurements
were referenced as if already understood. He leads the project but does not hold every document's contents
in working memory, especially documents Claude authored minutes earlier. Coded references force him to go
look things up just to follow a sentence.

Rule 6 added 2026-09-22, when Tiran wrote "When you talk about coverage, define what you mean."
He was right: across the parity study the word meant five different things — flag recall at stage 1,
a *correctness* rate at stage 2 (`env_covered_rate`, which made "0.185 covered" read as a reach figure
when it meant most requests were wrong), sample size at stage 3, and the paper's real-world reach
elsewhere. Pinning the definitions down also exposed a real error: the stage-2 figure had been computed
as 24 values divided by 27, silently counting `uniq`'s undefined cells as zeros. Correct figure 0.208,
not 0.185. Imprecise vocabulary was hiding an arithmetic mistake, not just causing confusion.

Rule 7 added 2026-09-22, when Tiran said: "Whenever you ask me a question, please qualify and explain it
in simple, non-technical terms. You can't just introduce me to Section C of the document I didn't review."
The trigger was a four-part decision prompt during task 010 (the execution console) that asked him to
confirm "decision 6" and "the field list from §6.6", and to choose a line counter by naming `cloc`, `scc`
and `tokei` with no word on what a line counter was for. Every option was written from inside a task
document he had not read. Rules 1-3 already covered this; the failure was applying them to prose but not
to the questions themselves.

Rule 8 added 2026-09-23, when Tiran said: "that's not english. always explain your terminology and be
simple and descriptive... please explain your observations 1-4 clearly as if i dont know anything."
The trigger was a four-item findings list that called a test sample *degenerate*, coined *bare `tail`*
without saying it meant the command `tail` typed on its own with no flags and no filename, and leaned on
`--limit 5`, "stage 3" and "campaign" as if each were self-explanatory. Rules 1-3 did not catch it because
none of those were project shorthand — *degenerate* is standard technical English, and that is exactly why
it slipped through. The lesson: the test is not "is this term from one of our documents," it is **"would
someone who has never seen this project understand the sentence."** Note the request was for the
*explanation* to be simple, not the finding — all four findings were correct and none were dropped when
rewritten plainly; they got longer and clearer.

**How to apply:** applies to all conversational replies, summaries, and status updates. It does *not* mean
dumbing down the technical substance or hiding detail — the analysis stays rigorous, the *explanation* gets
plainer. Written artifacts (planning docs, analysis docs) may still use precise numbered/sectioned
conventions internally, since that is what makes them citable for the paper; but when talking *about* those
artifacts in conversation, translate.

Rule 7 also binds the **skills that ask Tiran questions**, not just conversation. On 2026-09-22 he asked
for it to be carried into the `task-creator` skill specifically, since writing a task document always
means asking him to decide things. That skill now has an "Asking Tiran questions" section stating the
rule inline, so it applies even in a session that never loads this memory. Any other skill that puts
questions to him should carry the same section. Related: [[feedback-v1-v2-framing]] covers a different
kind of framing rule (tone toward v1), not this one.

**Shared copy (task 023, 2026-11-28):** this note is kept in both `caruca_v2/memory/` and `caruca-naive-llm/memory/`. The newer edit wins; copy it to the other repo. `memory/check_shared.sh` lists the shared files and diffs them against the sibling checkout.
