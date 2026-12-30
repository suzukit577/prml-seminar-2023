# PRML reading group slides

[日本語](README.ja.md)

I prepared these slides for a 2023 reading group on Christopher M. Bishop’s *Pattern Recognition and Machine Learning*. The decision theory deck asks how the cost of an error changes a classification rule. The regression deck connects likelihood, least squares and orthogonal projection.

This personal archive contains my explanations, derivations, TeX and TikZ files, and the PDFs built from them. The book's author, Microsoft Research and Springer Nature have not produced or endorsed these slides.

## Slides

| Topic | Book sections | English | Japanese |
| --- | --- | --- | --- |
| Decision theory | 1.5.1–1.5.3 | [PDF](pdf/decision-theory.pdf) | [PDF](pdf/decision-theory.ja.pdf) |
| Linear regression models | 3.1.1–3.1.2 | [PDF](pdf/linear-regression.pdf) | [PDF](pdf/linear-regression.ja.pdf) |

## Build both editions

Install Bash, Make and TeX Live with `uplatex`, `latexmk` and `dvipdfmx`. Check the toolchain first.

```sh
make check-env
```

To build all four PDFs, run the following command at the repository root.

```sh
make pdf
```

The build script uses the local toolchain under `.tooling/2026basic/` when available and otherwise looks on `PATH`. It needs no network access or API key. It writes intermediate files to the ignored `build/` directory and copies the completed decks into `pdf/`.

## Editing the slides

Edit the English `.tex` and Japanese `.ja.tex` files under `tex/`. Both use the drawings in `figures/`. Check the notation, assumptions and references side by side after a change. If a PDF differs from its TeX file, rebuild it and review the result before committing both.

```text
.
├── tex/       # English and Japanese slides
├── figures/   # Shared TeX and TikZ drawings
├── pdf/       # Generated slides
├── scripts/   # Build and environment checks
├── Makefile   # Build commands
└── latexmkrc  # upLaTeX and dvipdfmx settings
```

## Figures

I drew the diagrams in TeX and TikZ. The following drawings adapt figures from Bishop (2006). The slides also cite the corresponding figure numbers.

| Drawing | Figure in the book |
| --- | --- |
| `figures/decision-boundary.tex` | Figure 1.24 |
| `figures/reject-option.tex` | Figure 1.26 |
| `figures/basis.tex` | Figure 3.1 |
| `figures/projection.tex` | Figure 3.2 |

See the [PRML book page](https://www.microsoft.com/en-us/research/people/cmbishop/prml-book/) for copyright information and the terms for using the original figures in noncommercial teaching and research.

## Reference

- Christopher M. Bishop, [*Pattern Recognition and Machine Learning*](https://link.springer.com/book/9780387310732), Information Science and Statistics, Springer, New York, 2006. ISBN 978-0-387-31073-2.
