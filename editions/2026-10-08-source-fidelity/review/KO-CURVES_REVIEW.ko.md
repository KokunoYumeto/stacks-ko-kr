# 제53장 곡선 — 원문 충실성 복원

**원문 읽기 두 곳을 복원하고 번역의 논리 표현 두 곳을 바로잡은 국소 작업이다. 장 전체의 감사 완료나 공개판 교체를 뜻하지 않는다.**

[작업용 LaTeX](../src/curves.tex) · [검증 기록](KO-CURVES_PARTIAL_VALIDATION.json) · [전체 대조 문맥](KO-CURVES_CONTEXTUAL_RESTORATIONS.json)

기준은 공식 Stacks Project의 고정 커밋 a04446e57ec1fbc252a871afcec7752fb2807b14이다. 번역 자체는 비공식 AI 보조 번역이며, Stacks 저자의 번역이나 승인을 받은 판본으로 표시하지 않는다. 기존 공개판의 원문은 보존한다.

## KO-CURVES-FIDELITY-001

[공식 원문, 4223행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L4223)

원문은 첫째 Fitting 아이디얼로 정의되는 닫힌 부분스킴만 지정한다. 번역에 추가된 « 특이점자리, 즉 »라는 해설은 원문에 없으므로 본문에서 분리한다. 기존의 정의와 한국어 수학 용어는 보존한다.

원문:
```tex
Namely, let $Z \subset X$ be the closed subscheme
of $X$ defined by the first Fitting ideal of $\Omega_{X/k}$.
```
기존 번역:
```tex
$Z\subset X$를 $X$의 특이점자리, 즉 $\Omega_{X/k}$의 첫째 Fitting 아이디얼로 정의되는 닫힌
부분스킴이라 하자.
```
복원된 번역:
```tex
$Z\subset X$를 $\Omega_{X/k}$의 첫째 Fitting 아이디얼로 정의되는 $X$의 닫힌
부분스킴이라 하자.
```

## KO-CURVES-FIDELITY-002

[공식 원문, 4255행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L4255)

원문에서는 x 막대가 X의 아래첨자 안에 들어 있다. 번역은 이를 국소환의 점을 나타내는 바깥 아래첨자로 고쳤다. 수학적으로 타당해 보이는 교정이더라도 원문 충실 번역에서는 조용히 반영하지 않으며, 이 한 곳만 원문대로 복원한다. 다른 올바르게 적힌 국소환은 바꾸지 않는다.

원문:
```tex
\mathcal{O}_{X_{\overline{k}, \overline{x}}}
```
기존 번역:
```tex
$\mathcal{O}_{X_{\overline{k}},\overline{x}}$에서 $\mathfrak m_{\overline{x}}$를
```
복원된 번역:
```tex
$\mathcal{O}_{X_{\overline{k},\overline{x}}}$에서 $\mathfrak m_{\overline{x}}$를
```

## KO-CURVES-FIDELITY-003

[공식 원문, 2339행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L2339)

원문의 if and only if는 두 방향의 함의를 말하지만 기존의 경우에만은 필요조건만을 명시한다. 필요충분조건으로 양방향을 복원한다. 순한 분기의 정의, 잉여체의 분리성, 분기지수와 표수의 서로소 조건, 뒤의 증명이 부족하다는 단서는 모두 그대로 둔다. 서울대 대학원 강의노트 다변수복소함수론의 명제 1.11, 인쇄 90쪽에서 필요충분조건의 용례와 양방향 증명을 실제 확인했다. 이 전거는 논리 표현에 한정되며 분기 이론 자체의 외부 검증을 뜻하지 않는다.

원문:
```tex
This precise formula will hold if and only
if all the ramification is tame
```
기존 번역:
```tex
이 정확한 공식은 모든 분기가 순한 경우,
즉 잉여체 확장 $\kappa(x)/\kappa(y)$가 분리이고 $e_x$가 $k$의 표수와 서로
소인 경우에만 성립하지만, 위의 논증만으로는 이를 증명하기에 충분하지 않다.
```
복원된 번역:
```tex
이 정확한 공식이 성립할 필요충분조건은 모든 분기가 순한 것, 즉
잉여체 확장 $\kappa(x)/\kappa(y)$가 분리이고
$e_x$가 $k$의 표수와 서로
소인 것이다. 다만 위의 논증만으로는 이를 증명하기에 충분하지 않다.
```

## KO-CURVES-FIDELITY-004

[공식 원문, 4157행](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/curves.tex#L4157)

원문은 반대의 경우에만 소행렬식 아이디얼이 1을 포함한다고 하는 귀류 논증이다. 기존 번역은 otherwise에 해당하는 조건을 빠뜨려 1을 포함함을 단정하는 것처럼 읽힌다. 그렇지 않으면을 복원하여 조건의 범위를 명시한다. 원문의 수식과 앞뒤 추론은 바꾸지 않으며 새로운 수학 용어를 도입하지 않는다.

원문:
```tex
Note that $I \not = \mathfrak m_A$ otherwise the ideal of minors
would contain $1$.
```
기존 번역:
```tex
소행렬식 아이디얼이
$1$을 포함할 것이므로 $I\not =\mathfrak m_A$임을 주목하자.
```
복원된 번역:
```tex
$I\not =\mathfrak m_A$임을 주목하자. 그렇지 않으면 소행렬식
아이디얼이 $1$을 포함하게 된다.
```

## 확인 범위

수정이 있는 세 문맥의 영어와 한국어 전체를 대조했다. 프랑스어판에서 바뀌었던 조건 번호 (5)는 한국어판에서 이미 원문대로 남아 있다. 다른 언어의 수정을 일괄 전파하지 않았다. [실제 열람한 논리 표현 전거](KO-CURVES_CONSULTED_CANON.json)는 필요충분조건에 한정된다. 나머지 수식 후보, 미번역된 수식 내 문구, 용어의 학술 전거 및 장 전체의 문장은 별도로 검토해야 한다. 사람 전문가의 검토를 받은 것으로 표시하지 않으며, 향후 검토를 환영한다.
