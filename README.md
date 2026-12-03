# Explicit mixed Hom bases for the binary wreath-product tower

## AI usage disclaimer

All proof ideas are generated with the assistance of Codex and GPT-6.1 Sol, using theories developed in [Bimodule String Diagrams and the Generalized Mackey Decomposition](https://github.com/Alphabeta-Math/mackey-bimodule-diagrams-lean).

**✓ Lean verified**: actual tensor-bimodule Hom basis, recursive labels, dimension formulas and pure-tensor formula.

English and Lean proofs of the mixed induction–restriction **bimodule Hom-space question** in Im–Oğuz, [arXiv:2106.07776v2, §5, first bullet](https://arxiv.org/abs/2106.07776). By **Ian Xiao (Alphabeta-Math)**, with Codex and GPT-6.1 Sol proof assistants.

## English proof

- **[Read the PDF](english/mixed-hom-vector-spaces.pdf)**
- **[LaTeX source](english/mixed-hom-vector-spaces.tex)**
- [Prerequisites and English–Lean correspondence](docs/prerequisites.txt)
- [Three independent English–Lean translation reviews](docs/reviews/english-lean)

The proof gives recursive basis labels, explicit maps on every pure tensor, and a closed dimension formula. Let $A_0=1$, $A_{j+1}=A_j\wr C_2$, with the first-branch embeddings, and set

$$B_p=\mathbb C[A_m]\otimes_{\mathbb C[A_p]}\mathbb C[A_n].$$

For $p,q\leq\min(m,n)$, write $N_j=|A_j|$, $c_j$ for the number of conjugacy classes, and $P(a,b)=\prod_{j=a}^{b-1}N_j$. Then

$$\dim \mathrm{Hom}(B_p,B_q)=\frac{N_mN_n}{N_pN_q}+(c_{\min(p,q)}-1)P(p,m)P(q,n).$$

The English proof specifies the actual basis maps, not just their number. This repository addresses the selected mixed-Hom question; it does not claim a presentation or equivalence for the entire category in the paper.

## Lean proof

[StandaloneWreathMixedHom.lean](StandaloneWreathMixedHom.lean) is the self-contained, Mathlib-only proof. The primary project pins **Lean 4.33.1** and Mathlib **`0df444a360eaa60ab8c11dca51a86af692955474`**. [Check.lean](Check.lean) imports and audits 13 key declarations, including the recursive quotient classification, the actual tensor-bimodule basis, its formula on every pure tensor, both dimension formulas, and representative invariance.

The audited proofs use only `propext`, `Classical.choice` and `Quot.sound`. A separately checked [Lean 4.36.0-rc2 version](compat/native4.36) is retained for compatibility with the original development environment.

With [elan](https://github.com/leanprover/elan) installed, prepare dependencies and run:

```bash
lake update
lake exe cache get
bash check.sh
```

For the other pinned version, run the same commands from `compat/native4.36`. The cache download can be several gigabytes. No compiled objects or dependency caches are committed here.

To rebuild the English PDF with a LaTeX installation providing `pdflatex`:

```bash
bash scripts/build-english.sh
```

## Submission status

[Draft formalization PR #99806](https://github.com/lefttosolve2/open-math-agents/pull/99806) was opened as **Alphabeta-Math**. The site requires human review and merge of a statement before the separate proof PR. Maintainers must also confirm that the selected §5 subquestion should use the broader catalogue ID.

- [Statement candidate](submission/StatementCandidate.lean)
- [Exact companion proof](submission/ProofCandidate.lean)
- [Local statement checker receipt](verification/statement-check.json)
- [Local exact-target proof checker receipt](verification/proof-check.json)

The statement candidate intentionally contains the required `main` placeholder for first-statement review. It is separate from the complete root Lean library. The companion proves its exact proposed target and passed the site's local checker, including the root-qualified type guard and standard-axiom audit. These local checks do not assert site acceptance, completed human review, awarded credit, or worldwide priority.

Historical build records are in [verification](verification); exact source provenance and the recorded API adaptations are in [provenance](provenance). Paths in archived evidence refer to the original proof bundle; the default 4.33 project is now at the repository root. The reproduction commands above require no private checkout.

## AI usage and responsibility

**Author's disclaimer:** Codex was used for ideation and Lean formalization. The proofs use machinery that I developed in [*Bimodule String Diagrams and the Generalized Mackey Decomposition*](https://github.com/Alphabeta-Math/mackey-bimodule-diagrams-lean). I take full responsibility for the correctness of the proofs and their formalization.

## Attribution and licence

The original question is due to Mee Seong Im and Can Ozan Oğuz. Owner-library and generated-proof provenance is retained. This contribution is released under [Apache-2.0](LICENSE); see [NOTICE](NOTICE). GitHub authorship and any eventual site credit belong to **Alphabeta-Math**.

## Abstract and submission review, 30 November 2026

Both articles now identify the exact source question, its scope, and the specific use of Ian Xiao’s string-diagram machinery. [Two independent GPT-6.1 Sol/high reviews](docs/reviews/abstract-20261130) accepted the abstracts and the new one-step statement. The mathematical sections and existing proofs are unchanged. The source findings and reading limits are recorded in the review reports.

[Published PDF](https://getcurious.cc/downloads/wreath-mixed-hom.pdf) · [Source-scoped draft PR #99806](https://github.com/lefttosolve2/open-math-agents/pull/99806) · [Publication record](docs/publication-20261130.json). The draft awaits catalogue scope splitting and human translation review.

## English disclosure revision

The [editorial revision receipt](publication/ai-usage-disclaimer/citation-revision.json) records the current PDF and source hashes. The mathematical bodies and all tracked Lean sources are unchanged. Earlier review, build and publication hashes describe their historical snapshots.
