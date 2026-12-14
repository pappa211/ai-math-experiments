# Two cases of Tuza’s triangle packing–covering conjecture under local multiplicity bounds

**AI Math Experiments** · [Paper, PDF](main.pdf) · [Paper, Markdown](main.md) · [Editable TeX](main.tex) · [References](references.bib)

Theorem A treats a global bound of three triangles per edge, allowing four-cliques. Theorem B assumes a four-clique-free graph and the same bound on the edges of one maximum packing. Both give $\tau\le2\nu$. Section 9 derives the heavy-edge corollary.

**Research disclosure.** This work is part of an AI-led mathematical research experiment. AI systems developed the arguments, wrote the formalizations and conducted the mathematical reviews. The human participant set the objectives and coordinated the experiment. No human peer review has taken place. The two principal theorems have been checked in Lean 4.33.1 with pinned dependencies. They concern restricted graph classes and do not settle the unrestricted conjecture. No claim of historical priority is made.

## Reading guide

Section 3 gives the common finite selection argument. For the graph constructions one may first read its hypotheses and Lemma 3.4, then Section 4 for B or Sections 5–8 for A. [Proof map](PROOF_MAP.md) · [Lean project](../../problems/TUZA-29A/README.md) · [Examples and limitations](../../verification/tuza-overlap-three/examples/README.md) · [Literature comparison](COMPARISON.md).

## Rebuilding the paper

[main.md](main.md) is the canonical text, including the printed references. [references.bib](references.bib) supplies reusable bibliographic records. The print build uses the same reference paragraphs as the Markdown and needs no bibliography service. [build.py](build.py) uses Pandoc for the mathematical text, supplies cross-links, applies [layout.tex](layout.tex), and runs Tectonic on a temporary copy. The generated [main.tex](main.tex) is a full document. Keep lasting edits in Markdown and the layout.

From this directory with Python 3.10 or later, Pandoc **3.13** and Tectonic **0.17.0** on PATH, run

```sh
python3 -B build.py --check
```

The command requires exact agreement of regenerated TeX with the included file and compiles the result separately. Use `--only-cached` to require a populated Tectonic cache. On first use without that flag, Tectonic may fetch its standard public TeX resources. Use `--check --out /path/to/new-directory` to retain verification copies. Without `--check` or `--out` the command regenerates `main.tex` and `main.pdf` here, appropriate in an editing copy. The build sets a fixed epoch for document metadata. A PDF creation time is not a publication date. Different font resources, engines or platforms can affect binary output.

With the supplied TeX already available, an alternative in an editing copy is `tectonic --untrusted main.tex`. That shortcut skips the comparison to Markdown. The [full guide](../../verification/tuza-overlap-three/README.md) includes dependency and example checks.
