# English–Lean translation review

Three independent GPT-6.1 Sol agents, each at high reasoning effort, reviewed commit `b503f2eefa52c872e6a74d9d84258ec4f3c21c83` on 30 November 2026. Each reviewed the entire article independently, without consulting another review. The article and proof files were held fixed throughout; their hashes are in [input-sha256.json](input-sha256.json).

All three found **no substantive semantic translation error** in Theorem 1 or Lemmas 2–7. Each report also maps the definitions and important unnumbered assertions to actual Lean suppliers, distinguishing direct formal results, elementary consequences, and English source-interpretation bridges.

| Review | Coverage and verification |
| --- | --- |
| [Reviewer 1](reviewer-1.md) | All numbered results and important unnumbered claims; targeted cached-import class-recurrence and all-zero checks; action, tensor, normalization and version comparisons. |
| [Reviewer 2](reviewer-2.md) | All numbered results and important unnumbered claims; existing `Check.lean` audit and targeted checks of the first dimension expression, class recurrence and boundary cases. |
| [Reviewer 3](reviewer-3.md) | 64-row statement coverage table; targeted cached-import recurrence, boundary and axiom checks; submission and native comparisons. |

The checked details include the four level inequalities, first-branch inclusions, source and target balancing subgroups, inverse in the right action, order of every factor in the basis formula, stabilizer multiplicity, characteristic-zero hypothesis, and rational versus natural division. Generic classification assumptions are discharged by the tower-specific results.

The reports identify three distinctions to preserve:

- The article and root/native library cover every characteristic-zero field and all permitted `p,q`. The statement PR specializes to complex coefficients and `p ≠ q`, using the equivalent balanced-permutation model.
- The root/native library chooses a representative within each verified base conjugacy class; the submission spells out a recursive choice. The article permits either, and orbit-average invariance makes the resulting maps equal.
- Some elementary corollaries, such as symmetry and boundary simplifications, follow from exported results without separately named declarations. The source's permutation realization and induction/restriction functor interpretation are English mathematical bridges; the formal theorem is about the specified tensor-bimodule Hom spaces.

Reviewer 3 found one low-severity documentation defect: the prerequisite ledger cited unavailable legacy class-recurrence suppliers. After the reviews, [the ledger](../../prerequisites.txt) was corrected to cite current `WreathConjugacy.wreath_class_card` and `WreathMixedHom.c_eq_conjClasses`. Its stale submission-status introduction was also updated. No article or mathematical Lean source changed.

The three reviewers' successful targeted Lean files are preserved unchanged in [evidence](evidence). From the repository root, with the existing compiled standalone library available, they can be run as `lake env lean docs/reviews/english-lean/evidence/reviewer-N.lean`, replacing `N` with `1`, `2` or `3`. These are review checks against the cached library; the review did not rebuild Mathlib or recompile the native version or submission companion. Existing full-build receipts remain separate.

The original independent reports retain their individual evidence and limits, including source-paper observations. Their shared conclusion concerns the English–Lean translation of this mixed-Hom result.
