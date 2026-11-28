#!/usr/bin/env bash
# Task 023 (2026-11-28): the files below exist in both caruca_v2 and caruca-naive-llm. This script diffs each
# against the sibling checkout and exits 1 if any differ, so drift between the two copies is a visible diff.
# Run it from either repo root after editing a shared memory note or DESIGN.md.
here=$(cd "$(dirname "$0")/.." && pwd)
case "$(basename "$here")" in
  caruca_v2) sib="$here/../caruca-naive-llm" ;;
  caruca-naive-llm) sib="$here/../caruca_v2" ;;
  *) echo "run from caruca_v2 or caruca-naive-llm (this is $(basename "$here"))" >&2; exit 2 ;;
esac
[ -d "$sib" ] || { echo "sibling checkout not found at $sib; nothing to compare" >&2; exit 0; }
shared="DESIGN.md .impeccable/design.json memory/check_shared.sh"
for n in caruca_v1_matcher_behaviour caruca_v1_value_generation caruca_v1_class_combining_rule caruca_v1_eval_tooling_notes caruca_grep_grammar_single_shape pash_grep_annotation_current_vs_json caruca_v1_pash_json_compat caruca_v1_cross_platform_assets feedback_never_modify_v1_source feedback_caruca_trace_no_oversubscription project_key_people dev_machine_paths feedback_plain_language feedback_be_brief feedback_no_ai_credit feedback_v1_v2_framing feedback_handout_workflow project_dual_objectives project_greenberg_caruca_purpose feedback_v1_questions_stay_v1 project_proposal_reviews_vision project_v1_content_public_ok project_v1_prompt_licensing mac_lima_tracing_env caruca_v1_macos_annotate_limitation caruca_v1_pipeline_reference feedback_large_media_out_of_git user_dictation_spellings feedback_herdr_worker_model_choice design_system_record project_naive_llm_repo_split; do shared="$shared memory/$n.md"; done
rc=0
for f in $shared; do
  if [ ! -f "$sib/$f" ]; then echo "MISSING in sibling: $f"; rc=1; continue; fi
  if ! cmp -s "$here/$f" "$sib/$f"; then echo "DIFFERS: $f"; rc=1; fi
done
[ $rc -eq 0 ] && echo "all $(echo $shared | wc -w | tr -d ' ') shared files identical"
exit $rc
