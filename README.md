# PRML 輪読会 発表資料

2023 年に実施した、Christopher M. Bishop の *Pattern Recognition and Machine Learning* を題材とする輪読会の発表資料をまとめた個人アーカイブである。

本資料は書籍の著者、Microsoft Research、Springer Nature が作成・承認した公式資料ではない。発表者が輪読会に向けて整理した説明、数式、TeX／TikZ source と、その生成 PDF を収録している。

## 発表資料

| 内容 | 参考文献の対応箇所 |
| --- | --- |
| [線形回帰モデル](pdf/linear-regression.pdf) | 3.1.1–3.1.2 節 |
| [決定理論](pdf/decision-theory.pdf) | 1.5.1–1.5.3 節 |

`tex/` と `figures/` を編集可能な source、`pdf/` を source から生成した閲覧用資料とする。中間生成物は `build/` に出力し、Git では管理しない。

## ビルド

Bash、Make と、`uplatex`、`latexmk`、`dvipdfmx` を含む TeX Live を使用する。環境と使用される TeX toolchain は次のコマンドで確認できる。

```sh
make check-env
```

二つの資料を生成する。

```sh
make pdf
```

`scripts/build-pdf.sh` は、Git 管理外の `.tooling/2026basic/` に toolchain がある場合はそれを優先し、なければ `PATH` 上の TeX Live を使用する。生成途中のファイルは `build/`、公開用 PDF は `pdf/` に保存する。ビルド時の network access や API key は不要である。

## ディレクトリ構成

```text
.
├── tex/       # 発表資料本体の TeX source
├── figures/   # TeX／TikZ で作成した図
├── pdf/       # source から生成した閲覧用 PDF
├── scripts/   # build と TeX 環境確認
├── Makefile   # 公開 entry point
└── latexmkrc  # upLaTeX と dvipdfmx の設定
```

## 図版

`figures/` の図は発表者が TeX／TikZ で作成した。一部の模式図は Bishop (2006) の対応する図を参考に再構成しており、対応する Figure 番号を各スライドにも記載している。

| source | 参考にした原著の図 |
| --- | --- |
| `figures/decision-boundary.tex` | Figure 1.24 |
| `figures/reject-option.tex` | Figure 1.26 |
| `figures/basis.tex` | Figure 3.1 |
| `figures/projection.tex` | Figure 3.2 |

原著図版の著作権と非商用の教育・研究目的における利用条件は、[PRML 公式ページ](https://www.microsoft.com/en-us/research/people/cmbishop/prml-book/)を参照する。

## 参考文献

- Christopher M. Bishop, [*Pattern Recognition and Machine Learning*](https://link.springer.com/book/9780387310732), Information Science and Statistics, Springer, New York, 2006. ISBN 978-0-387-31073-2.
