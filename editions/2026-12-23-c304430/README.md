# Stacks Project 한국어 번역, 2026년 12월 23일판

영어 원서의 2026년 12월 17일 개정 [`c304430680`](https://github.com/stacks/stacks-project/tree/c304430680067bbf297f5de395d173e0d2e42e3a)을 따른다. 번역은 AI가 했으며 영어 원서가 우선한다.

| 파일 | 내용 |
|---|---|
| `src/` | 책 전체의 LaTeX 소스: `reader.tex`가 주 파일이고, 116장이 저마다 한 파일이며, `index.tex`는 영어와 나란히 놓은 색인, `appendix_1_glossary.tex`와 `appendix_2_notation.tex`는 두 부록, `fdl-body.tex`는 허가서의 영어 원문이다 |
| `CHANGES_2026-12.tsv` | 2026년 12월 8일부터 17일까지 원서에서 바뀐 곳의 목록 |
| `TERMS.tsv` | 용어집의 표 |
| `REFERENCES_CORRECTED.tsv` | 영어 원서에서 장 이름과 번호가 맞지 않아 이 번역에서 바로잡은 참조 열세 곳 |
| `CONTRIBUTORS`, `COPYING` | 원서의 기여자 명단과 허가서 |
| `SOURCES.sha256` | 소스의 체크섬 |

## 조판

TeX Live 또는 MiKTeX(XeLaTeX, BibTeX, xeCJK, xy-pic, hyperref)와 글꼴 TeX Gyre Termes, TeX Gyre Heros, Latin Modern, 은 바탕, 은 돋움
(unfonts-core), Noto Serif CJK SC(이름에 쓰인 한자)가 필요하다. `src` 폴더에서 다음을 차례로 실행한다.

```text
xelatex reader
bibtex reader
xelatex reader
xelatex reader
xelatex reader
```

한 번에 5분에서 10분이 걸린다. 이 번역에서 다른 언어로 옮기거나 고쳐 쓰려면 `src`의 각 장에서 시작하면 된다. 수식과 라벨과 참조는 원서와
같으므로 그 사이의 글만 다루면 된다.

## 만든 이

- 원서: Aise Johan de Jong 및 `CONTRIBUTORS`에 실린 사람들.
- 첫 번역: OpenAI Codex, GPT-5.6 Sol, 추론 강도 ultra(2026년 9월). 2026년 10월 8일의 수정: OpenAI Codex, GPT-6 Astra, 추론 강도 ultra.
- 이 판: Claude Opus 5.6(Anthropic). 바뀐 곳과 제59장의 번역과 다시 읽기, 용어집과 표기 부록은 추론 강도 high, 나머지 작업은 추론 강도 max.

이용 허락: 원서와 같이 GNU 자유 문서 사용 허가서 1.2판 또는 그 이후의 판.
