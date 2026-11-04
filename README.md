# Stacks Project 한국어 번역

영어 Stacks Project(고정 판본 `a04446e57ec1fbc252a871afcec7752fb2807b14`) 전 116장의 한국어 번역입니다.
7,211쪽 PDF, 본문 전체가 포함된 누적 LaTeX, 편집 가능한 전체 소스와 온라인 웹판이 있습니다. Stacks Project는
대수적 스택과 그 정의에 필요한 대수기하학을 다루는 공개 교재이자 참고서입니다.

[전체 116장 온라인으로 읽기](https://kokunoyumeto.github.io/stacks-zh-hans-cn/ko/index.html) · [언어와 판본 선택](https://kokunoyumeto.github.io/stacks-zh-hans-cn/)

## 만든 방법

번역은 AI가 했습니다. 최초 번역: OpenAI Codex — GPT-5.6 Sol, Ultra effort.
2026년 10월 8일 수정판의 열두 문구 현지화, 검증된 수정의 통합·빌드·공개 및 안내문: OpenAI Codex — GPT-6 Astra,
Ultra effort. 기존 번역과 수정의 제작 기록은 각 판본에 보존되어 있습니다.

[번역 선택 색인](review/translation-choices/README.md)은 원문·번역문의 정확한 위치,
실제로 참조한 용어 사용례, 선택 이유, 대안 및 불확실성을 연결합니다.
직접적인 사용례, 간접 근거 및 모델에 따른 잠정 판단을 구분합니다.
공개 색인의 범위는 한정되어 있으며 전 장의 모든 표현이 검토되었다는 주장은 아닙니다.
영어 원문의 수학적 정정 제안과 독자적인 추가 내용은 번역 선택과 별도로 기록합니다.
2026년 10월 8일 수정판의 수정 색인(아래)은 이번 판의 변경 근거를 별도로 보존합니다.

## 현황

모든 장의 번역문이 있지만, 모든 표현의 용어 정규화나 전문가의 전면적인 인간 검토는 완료되지 않았으며 오류가 남아
있을 수 있습니다. 대수기하학 전문가의 정정과 검토를 환영합니다.

### 2026년 10월 8일 수정판

제53장 곡선의 원문 읽기 복원 2곳, 번역 논리 수정 2곳, 수식 안의 독자용 문구 12곳과
제59장 에탈 코호몰로지의 원문 대조 문맥 65곳을 반영했다. 나머지 114개 장의 본문은
이전 공개판과 바이트 단위로 같다. 공식 원문의 수학을 고치는 AI 통합판과는 구별한다.
[수정 근거와 원문·번역 선택 색인](editions/2026-10-08-source-fidelity/review/README.ko.md),
[빌드·검토 범위와 한계](editions/2026-10-08-source-fidelity/RELEASE.ko.md)를 함께 공개한다.
전 장의 새 언어 감사나 인간 전문가 인증을 주장하지 않는다.

[공개 다운로드 검증 기록](receipts/2026-10-08-source-fidelity/PUBLIC_RECEIPT.json):
GitHub의 6개 공개 파일의 크기·SHA-256이 일치하고, 두 소스 ZIP의 215개 항목도
다시 열어 모두 확인했다. 이전 공개판의 파일과 공개 접근은 그대로 보존한다.

온라인 장별 웹판에도 이번 제53장·제59장 수정본을 반영했다. 나머지 114장의 웹 본문은
그대로 보존했다. [웹판 공개 검증 기록](receipts/2026-10-08-source-fidelity/HTML_PUBLIC_RECEIPT.json)은
GitHub의 130개 파일과 실제 웹사이트의 120개 파일에 대한 익명 다운로드의 크기·SHA-256 일치를 기록한다.
[웹판의 전체 편집 가능 소스](https://kokunoyumeto.github.io/stacks-zh-hans-cn/ko/reader-ko-source-20261008.zip)에서
118개 HTML 파일을 다시 생성하여 모두 바이트 단위로 일치함을 확인했다.

## 내용

1. [전체 PDF（7,211쪽）](https://github.com/KokunoYumeto/stacks-ko-kr/releases/download/ko-kr-2026.10.08-source-fidelity-r1/00_Stacks_Project_ko-KR_Cumulative_116_Chapters.pdf)
2. [본문 전체가 포함된 누적 LaTeX 직접 다운로드](https://github.com/KokunoYumeto/stacks-ko-kr/releases/download/ko-kr-2026.10.08-source-fidelity-r1/01_Stacks_Project_ko-KR_Cumulative_116_Chapters.tex)
3. [완전한 편집 가능 소스와 빌드 자료](https://github.com/KokunoYumeto/stacks-ko-kr/releases/download/ko-kr-2026.10.08-source-fidelity-r1/02_Stacks_Project_ko-KR_Complete_116_Chapter_Source.zip)
4. [이번 판의 장별 LaTeX](editions/2026-10-08-source-fidelity/src/)
5. [이전 공개 판본](https://github.com/KokunoYumeto/stacks-ko-kr/releases)

웹판은 장 목록, 상호 참조 및 대응 위치의 언어 전환을 제공합니다.
AI 통합 영어판과 번역판은 서로 다른 수학적 판본이므로 장의 대응이 내용의 동일성을
보장하지 않습니다. 수식 표시에 필요한 고정 버전 구성 요소는 네트워크에서 불러옵니다.
지원하지 않는 일부 TeX는 코드로 보존합니다. 원래 PDF와 LaTeX도 함께 확인할 수 있습니다.

## 출처와 크레디트

- The Stacks project authors, [The Stacks Project](https://stacks.math.columbia.edu/)([고정 판본 `a04446e5`](https://github.com/stacks/stacks-project/tree/a04446e57ec1fbc252a871afcec7752fb2807b14)).
- 이 번역은 공식 판본이 아니며 Stacks Project의 승인을 뜻하지 않습니다.
- [이전 영어 안내（역사 기록）](README.before-reader-20260922.en.md).

## 라이선스

원저작물의 GNU Free Documentation License 1.2 이상 조건을 계승합니다.
