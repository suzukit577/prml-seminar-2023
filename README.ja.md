# PRML 輪読会 発表資料

[English](README.md)

2023 年に Christopher M. Bishop の *Pattern Recognition and Machine Learning* を輪読したときの発表資料をまとめました。決定理論では誤分類の損失が判断にどう影響するかを考え、線形回帰では最尤推定、最小二乗法、正射影の関係をたどります。

発表者がまとめた説明、数式、TeX と TikZ のソース、それらから生成した PDF を収録しています。書籍の著者、Microsoft Research、Springer Nature が作成・承認した公式資料ではありません。

## 発表資料

| 内容 | 書籍の対応箇所 | 日本語 | 英語 |
| --- | --- | --- | --- |
| 決定理論 | 1.5.1–1.5.3 節 | [PDF](pdf/decision-theory.ja.pdf) | [PDF](pdf/decision-theory.pdf) |
| 線形回帰モデル | 3.1.1–3.1.2 節 | [PDF](pdf/linear-regression.ja.pdf) | [PDF](pdf/linear-regression.pdf) |

## 日英両版のビルド

Bash、Make と、`uplatex`、`latexmk`、`dvipdfmx` を含む TeX Live を使用します。次のコマンドで使用する環境を確認できます。

```sh
make check-env
```

リポジトリのルートで次のコマンドを実行すると、2 資料の日英両版、計 4 ファイルを生成します。

```sh
make pdf
```

`scripts/build-pdf.sh` は、Git 管理外の `.tooling/2026basic/` に実行環境がある場合はそれを優先し、なければ `PATH` 上の TeX Live を使用します。生成途中のファイルは `build/`、公開用 PDF は `pdf/` に保存します。ビルドにネットワーク接続や API キーは必要ありません。中間ファイルは Git で管理しません。

## 資料の編集

`tex/` にある英語版の `.tex` と日本語版の `.ja.tex` を編集します。両版とも `figures/` の図を使います。変更後は記号、前提条件、出典を照合してください。PDF が TeX の記述と異なるときは、再生成して内容を確認し、ソースと一緒にコミットします。

```text
.
├── tex/       # 日英の発表資料の TeX ソース
├── figures/   # TeX／TikZ で作成した図
├── pdf/       # ソースから生成した閲覧用 PDF
├── scripts/   # ビルドと TeX 環境確認
├── Makefile   # ビルド用のコマンド
└── latexmkrc  # upLaTeX と dvipdfmx の設定
```

## 図版

`figures/` の図は発表者が TeX／TikZ で作成しました。一部の模式図は Bishop (2006) の対応する図を参考に再構成しており、対応する Figure 番号を各スライドにも記載しています。

| ファイル | 参考にした原著の図 |
| --- | --- |
| `figures/decision-boundary.tex` | Figure 1.24 |
| `figures/reject-option.tex` | Figure 1.26 |
| `figures/basis.tex` | Figure 3.1 |
| `figures/projection.tex` | Figure 3.2 |

原著図版の著作権と非商用の教育・研究目的における利用条件は、[PRML 公式ページ](https://www.microsoft.com/en-us/research/people/cmbishop/prml-book/)を参照してください。

## 参考文献

- Christopher M. Bishop, [*Pattern Recognition and Machine Learning*](https://link.springer.com/book/9780387310732), Information Science and Statistics, Springer, New York, 2006. ISBN 978-0-387-31073-2.
