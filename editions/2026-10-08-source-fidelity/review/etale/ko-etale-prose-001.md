[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-001

`lemma-annihilated-by-degree`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L9519)

국소 자유 조건, 동치류, 소멸, 외승, 절단, 부호 지표, 곡면 및 고유성의 뜻을 문장 전체에서 복원한다. class를 수업, free를 무료, power를 전력, map을 지도로 옮긴 오역은 수학적 내용을 훼손했다. 공식 원문의 수학적 주장이나 미해결 여부를 현대의 주장으로 바꾸지 않는다.

### 공식 원문

```tex
\label{lemma-annihilated-by-degree}
\begin{reference}
Argument taken from \cite{Saltman-torsion}.
\end{reference}
Let $S$ be a scheme. Let $\mathcal{A}$ be an Azumaya algebra which is
locally free of rank $d^2$ over $S$. Then the class
of $\mathcal{A}$ in the Brauer group of $S$ is annihilated by $d$.
\end{lemma}

\begin{proof}
Choose an \'etale covering $\{U_i \to S\}$ and choose isomorphisms
$\mathcal{A}|_{U_i} \to \SheafHom(\mathcal{F}_i, \mathcal{F}_i)$
for some locally free $\mathcal{O}_{U_i}$-modules $\mathcal{F}_i$
of rank $d$. (We may assume $\mathcal{F}_i$ is free.) Consider the
composition
$$
p_i : \mathcal{F}_i^{\otimes d} \to
\wedge^d(\mathcal{F}_i) \to \mathcal{F}_i^{\otimes d}
$$
The first arrow is the usual projection and the second arrow is
the isomorphism of the top exterior power of $\mathcal{F}_i$ with
the submodule of sections of $\mathcal{F}_i^{\otimes d}$ which transform
according to the sign character under the action of the symmetric group
on $d$ letters. Then $p_i^2 = d! p_i$ and the rank of $p_i$ is $1$.
Using the given isomorphism
$\mathcal{A}|_{U_i} \to \SheafHom(\mathcal{F}_i, \mathcal{F}_i)$
and the canonical isomorphism
$$
\SheafHom(\mathcal{F}_i, \mathcal{F}_i)^{\otimes d} =
\SheafHom(\mathcal{F}_i^{\otimes d}, \mathcal{F}_i^{\otimes d})
$$
we may think of $p_i$ as a section of $\mathcal{A}^{\otimes d}$
over $U_i$. We claim that $p_i|_{U_i \times_S U_j} = p_j|_{U_i \times_S U_j}$
as sections of $\mathcal{A}^{\otimes d}$. Namely, applying
Lemma \ref{lemma-end-unique-up-to-invertible}
we obtain an invertible sheaf $\mathcal{L}_{ij}$ and a canonical isomorphism
$$
\mathcal{F}_i|_{U_i \times_S U_j} \otimes \mathcal{L}_{ij}
\longrightarrow
\mathcal{F}_j|_{U_i \times_S U_j}.
$$
Using this isomorphism we see that $p_i$ maps to $p_j$.
Since $\mathcal{A}^{\otimes d}$ is a sheaf on $S_\etale$
(Proposition \ref{proposition-quasi-coherent-sheaf-fpqc}) we find a canonical
global section $p \in \Gamma(S, \mathcal{A}^{\otimes d})$. A local calculation
shows that
$$
\mathcal{H} =
\Im(\mathcal{A}^{\otimes d} \to \mathcal{A}^{\otimes d}, f \mapsto fp)
$$
is a locally free module of rank $d^d$ and that (left) multiplication
by $\mathcal{A}^{\otimes d}$ induces an isomorphism
$\mathcal{A}^{\otimes d} \to \SheafHom(\mathcal{H}, \mathcal{H})$.
In other words, $\mathcal{A}^{\otimes d}$ is the trivial element
of the Brauer group of $S$ as desired.
\end{proof}

\noindent
In this setting, the analogue of the isomorphism $\delta$ of
Theorem \ref{theorem-brauer-delta}
is a map
$$
\delta_S: \text{Br}(S) \to H_\etale^2(S, \mathbf{G}_m).
$$
It is true that $\delta_S$ is injective. If $S$ is quasi-compact or
connected, then $\text{Br}(S)$ is a torsion group, so in this case the
image of $\delta_S$ is contained in the {\it cohomological Brauer group} of $S$
$$
\text{Br}'(S) := H_\etale^2(S, \mathbf{G}_m)_\text{torsion}.
$$
So if $S$ is quasi-compact or connected, there is an inclusion $\text{Br}(S)
\subset \text{Br}'(S)$. This is not always an equality: there exists a
nonseparated singular surface $S$ for which $\text{Br}(S) \subset
\text{Br}'(S)$ is a strict inclusion. If $S$ is quasi-projective, then
$\text{Br}(S) = \text{Br}'(S)$. However, it is not known whether this holds for
a smooth proper variety over $\mathbf{C}$, say.





```

### 이전 번역

```tex
\label{etale-cohomology-lemma-annihilated-by-degree}
\begin{reference}
\cite{Saltman-torsion}에서 가져온 인수이다.
\end{reference}
$S$를 스킴으로 설정한다. $\mathcal{A}$를 Azumaya 대수라고 하자.
지역적으로는 계급이 없음$d^2$~ 위에$S$. 그럼 수업은
~의$\mathcal{A}$에서Brauer 군~의$S$에 의해 소멸된다$d$.
\end{lemma}

\begin{proof}
에탈 피복 $\{U_i \to S\}$를 선택하고 동형사상을 선택한다.
$\mathcal{A}|_{U_i} \to \SheafHom(\mathcal{F}_i, \mathcal{F}_i)$
일부 지역 무료 $\mathcal{O}_{U_i}$-가군 $\mathcal{F}_i$
순위 $d$. ($\mathcal{F}_i$는 무료라고 가정할 수 있다.)
구성
$$
p_i : \mathcal{F}_i^{\otimes d} \to
\wedge^d(\mathcal{F}_i) \to \mathcal{F}_i^{\otimes d}
$$
첫 번째 화살표는 일반적인 투영이고 두 번째 화살표는
$\mathcal{F}_i$의 상단 외부 전력의 동형사상
변환하는 $\mathcal{F}_i^{\otimes d}$의 절 서브모듈
대칭 그룹의 동작에 따라 기호 문자에 따라
$d$ 글자로. 그러면 $p_i^2 = d! p_i$이고 $p_i$의 순위는 $1$이다.
주어진 동형사상을 사용하여
$\mathcal{A}|_{U_i} \to \SheafHom(\mathcal{F}_i, \mathcal{F}_i)$
그리고 정식 동형사상
$$
\SheafHom(\mathcal{F}_i, \mathcal{F}_i)^{\otimes d} =
\SheafHom(\mathcal{F}_i^{\otimes d}, \mathcal{F}_i^{\otimes d})
$$
$p_i$을 $\mathcal{A}^{\otimes d}$의 절로 생각할 수 있다.
$U_i$ 이상. 우리는 주장 $p_i|_{U_i \times_S U_j} = p_j|_{U_i \times_S U_j}$
$\mathcal{A}^{\otimes d}$의 절로. 즉, 신청
보조정리 \ref{etale-cohomology-lemma-end-unique-up-to-invertible}
우리는 가역층 $\mathcal{L}_{ij}$ 및 표준 동형사상을 얻습니다.
$$
\mathcal{F}_i|_{U_i \times_S U_j} \otimes \mathcal{L}_{ij}
\longrightarrow
\mathcal{F}_j|_{U_i \times_S U_j}.
$$
이 동형사상을 사용하면 $p_i$가 $p_j$에 매핑되는 것을 볼 수 있다.
$\mathcal{A}^{\otimes d}$는 $S_\etale$의 층이므로
(명제 \ref{etale-cohomology-proposition-quasi-coherent-sheaf-fpqc}) 우리는 표준을 찾습니다
대역 절단 $p \in \Gamma(S, \mathcal{A}^{\otimes d})$. 로컬 계산
그것을 보여줍니다
$$
\mathcal{H} =
\Im(\mathcal{A}^{\otimes d} \to \mathcal{A}^{\otimes d}, f \mapsto fp)
$$
랭크 $d^d$ 의 로컬 프리 가군 이고 그 (왼쪽) 곱셈입니다
$\mathcal{A}^{\otimes d}$에 의해 동형사상을 유도한다.
$\mathcal{A}^{\otimes d} \to \SheafHom(\mathcal{H}, \mathcal{H})$.
즉, $\mathcal{A}^{\otimes d}$는 사소한 요소이다.
원하는 대로 $S$의 Brauer 군을 선택한다.
\end{proof}

\noindent
이 설정에서 동형사상 $\delta$의 아날로그
정리 \ref{etale-cohomology-theorem-brauer-delta}
지도이다
$$
\delta_S: \text{Br}(S) \to H_\etale^2(S, \mathbf{G}_m).
$$
$\delta_S$가 단사라는 것은 사실이다. $S$이 준 컴팩트하거나
연결이면 $\text{Br}(S)$는 비틀림 그룹이므로 이 경우
$\delta_S$의 상은 $S$의 {\it 코호몰로지적 Brauer 군}에 포함된다.
$$
\text{Br}'(S) := H_\etale^2(S, \mathbf{G}_m)_\text{torsion}.
$$
따라서 $S$가 준컴팩트 또는 연결인 경우 $\text{Br}(S)
\subset \text{Br}'(S)$. 이것이 항상 평등한 것은 아닙니다.
분리되지 않은 단일 표면$S$$\text{Br}(S) \subset
\text{Br}'(S)$ 이다 strict inclusion. 만약 $S$는 준투사법이다.
$\text{Br}(S) = \text{Br}'(S)$. 그러나 이것이 적용되는지 여부는 알려지지 않았습니다.
예를 들어 $\mathbf{C}$에 대한 부드러운 적절한 다양체이다.





```

### 수정 번역

```tex
\label{etale-cohomology-lemma-annihilated-by-degree}
\begin{reference}
이 논증은 \cite{Saltman-torsion}에서 가져왔다.
\end{reference}
$S$를 스킴이라 하자. $\mathcal{A}$를 $S$ 위에서 랭크 $d^2$인
국소 자유 Azumaya 대수라 하자. 그러면 $S$의 Brauer 군에서
$\mathcal{A}$의 동치류는 $d$에 의해 소멸한다.
\end{lemma}

\begin{proof}
에탈 피복 $\{U_i \to S\}$를 택하고, 동형사상
$\mathcal{A}|_{U_i} \to \SheafHom(\mathcal{F}_i, \mathcal{F}_i)$를 택하자.
여기서 $\mathcal{F}_i$는 랭크 $d$인 국소 자유
$\mathcal{O}_{U_i}$-가군이다. ($\mathcal{F}_i$가 자유 가군이라고 가정해도 된다.)
다음 합성을 생각하자.
$$
p_i : \mathcal{F}_i^{\otimes d} \to
\wedge^d(\mathcal{F}_i) \to \mathcal{F}_i^{\otimes d}
$$
첫 번째 화살표는 통상적인 사영이다. 두 번째 화살표는
$\mathcal{F}_i$의 최고차 외승과, $\mathcal{F}_i^{\otimes d}$의 절단 중
$d$개의 문자에 대한 대칭군의 작용 아래에서 부호 지표에 따라 변환되는
절단들이 이루는 부분가군 사이의 동형사상이다.
그러면 $p_i^2 = d! p_i$이고 $p_i$의 랭크는 $1$이다.
주어진 동형사상
$\mathcal{A}|_{U_i} \to \SheafHom(\mathcal{F}_i, \mathcal{F}_i)$와
표준 동형사상
$$
\SheafHom(\mathcal{F}_i, \mathcal{F}_i)^{\otimes d} =
\SheafHom(\mathcal{F}_i^{\otimes d}, \mathcal{F}_i^{\otimes d})
$$
을 이용하면 $p_i$를 $U_i$ 위의 $\mathcal{A}^{\otimes d}$의 절단으로
볼 수 있다. $\mathcal{A}^{\otimes d}$의 절단으로서
$p_i|_{U_i \times_S U_j} = p_j|_{U_i \times_S U_j}$임을 주장한다.
실제로 보조정리 \ref{etale-cohomology-lemma-end-unique-up-to-invertible}을
적용하면 가역층 $\mathcal{L}_{ij}$와 표준 동형사상
$$
\mathcal{F}_i|_{U_i \times_S U_j} \otimes \mathcal{L}_{ij}
\longrightarrow
\mathcal{F}_j|_{U_i \times_S U_j}.
$$
을 얻는다. 이 동형사상에 의해 $p_i$가 $p_j$로 보내짐을 알 수 있다.
$\mathcal{A}^{\otimes d}$는 $S_\etale$ 위의 층이므로
(명제 \ref{etale-cohomology-proposition-quasi-coherent-sheaf-fpqc}),
표준적인 전역 절단 $p \in \Gamma(S, \mathcal{A}^{\otimes d})$를 얻는다.
국소적으로 계산하면
$$
\mathcal{H} =
\Im(\mathcal{A}^{\otimes d} \to \mathcal{A}^{\otimes d}, f \mapsto fp)
$$
가 랭크 $d^d$인 국소 자유 가군이며, $\mathcal{A}^{\otimes d}$의
왼쪽 곱셈이 동형사상
$\mathcal{A}^{\otimes d} \to \SheafHom(\mathcal{H}, \mathcal{H})$를
유도함을 알 수 있다. 다시 말해, 원하는 대로 $\mathcal{A}^{\otimes d}$는
$S$의 Brauer 군의 자명한 원소이다.
\end{proof}

\noindent
이 상황에서 정리 \ref{etale-cohomology-theorem-brauer-delta}의 동형사상
$\delta$에 대응하는 것은 사상
$$
\delta_S: \text{Br}(S) \to H_\etale^2(S, \mathbf{G}_m).
$$
이다. $\delta_S$는 실제로 단사이다. $S$가 준콤팩트이거나 연결이면
$\text{Br}(S)$는 꼬임군이므로, 이 경우 $\delta_S$의 상은
$S$의 {\it 코호몰로지적 Brauer 군}
$$
\text{Br}'(S) := H_\etale^2(S, \mathbf{G}_m)_\text{torsion}.
$$
에 포함된다. 따라서 $S$가 준콤팩트이거나 연결이면 포함관계
$\text{Br}(S) \subset \text{Br}'(S)$가 성립한다.
항상 두 군이 같은 것은 아니다. $\text{Br}(S) \subset
\text{Br}'(S)$가 진포함인 비분리 특이 곡면 $S$가 존재한다.
$S$가 준사영이면 $\text{Br}(S) = \text{Br}'(S)$이다.
그러나 예를 들어 $\mathbf{C}$ 위의 매끄러운 고유 대수다양체에 대해서도
이 등식이 성립하는지는 알려져 있지 않다.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-001

원문 표현: `Argument taken from`

선택한 번역: `이 논증은`

논증의 출처를 나타내는 문장이다. 인수는 이 문맥의 argument가 아니다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-002

원문 표현: `locally free of rank`

선택한 번역: `국소 자유`

Azumaya 대수의 가군 조건과 명시된 랭크를 함께 보존한다. 자유의 부정이나 가격에 관한 뜻으로 읽지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-003

원문 표현: `the class`

선택한 번역: `동치류`

Brauer 군의 원소를 표현하는 Azumaya 대수의 동치류이다. 수업이라는 일상 뜻은 배제한다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-004

원문 표현: `is annihilated by`

선택한 번역: `에 의해 소멸한다`

군의 해당 원소에 d를 작용시킨다는 의미이다. 새로운 가정이나 지수 조건은 덧붙이지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-005

원문 표현: `isomorphisms`

선택한 번역: `동형사상`

선택하는 대수의 동형과 국소 자유 가군의 지시 대상을 문법적으로 연결한다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-006

원문 표현: `top exterior power`

선택한 번역: `최고차 외승`

외대수의 최고차 성분이며 수식은 wedge^d이다. 외부 전력은 이 대상을 뜻하지 않는다. 외대수는 읽은 한국어 자료에 실제로 있으나 외승이라는 단어 자체의 학술적 용례는 여기서 확인하지 못했다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-007

원문 표현: `the submodule of sections`

선택한 번역: `절단들이 이루는 부분가군`

변환 조건을 만족하는 절단의 부분가군이라는 제한을 보존한다. 부분가군의 단순 존재 주장으로 약화하지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-008

원문 표현: `sign character`

선택한 번역: `부호 지표`

대칭군의 부호 표현에 따른 변환을 뜻한다. 기호 문자는 잘못된 다의어 선택이다. 정확한 한국어 용어의 외부 학술 용례는 아직 미확인이다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-009

원문 표현: `canonical isomorphism`

선택한 번역: `표준 동형사상`

앞에서 택한 동형과 이후의 표준 동형을 구별한다. canonical을 규범적 정식이라는 일상 뜻으로 옮기지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-010

원문 표현: `as sections of`

선택한 번역: `의 절단으로서`

중첩 위의 두 절단의 동일성을 보존한다. 한쪽 제한이나 계수층을 바꾸지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-011

원문 표현: `invertible sheaf`

선택한 번역: `가역층`

국소화한 두 가군 사이의 꼬임을 주는 층이다. 읽은 보조자료의 invertible sheaf는 대응 개념을 보여 주지만 한국어 가역층이라는 표기 자체를 입증하지는 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-012

원문 표현: `global section`

선택한 번역: `전역 절단`

층 성질로 붙인 전역 절단과 그 후의 국소 계산을 구별한다. 새 존재 가정을 추가하지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-013

원문 표현: `(left) multiplication`

선택한 번역: `왼쪽 곱셈`

오른쪽 곱셈 f↦fp의 상으로 정의한 H에 대한 왼쪽 작용이라는 원문의 구별을 그대로 둔다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-014

원문 표현: `trivial element`

선택한 번역: `자명한 원소`

Brauer 군에서의 결론을 회복한다. 원래 오역처럼 다른 Brauer 군을 선택하는 절차가 아니다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-015

원문 표현: `is a map`

선택한 번역: `것은 사상`

델타에 대응하는 사상이라는 설명이며 지도라는 일상 뜻은 아니다. 다음 문장의 단사성도 유지한다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-016

원문 표현: `torsion group`

선택한 번역: `꼬임군`

유한차수 원소로 이루어진 군이라는 원문의 조건이다. 한국어 학술 용례의 독립 확인은 이 묶음에서 완료되지 않았다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-017

원문 표현: `cohomological Brauer group`

선택한 번역: `코호몰로지적 Brauer 군`

정의 수식과 포함관계를 그대로 두고 이름만 번역한다. 원문의 정의를 다른 Brauer 군 개념으로 바꾸지 않는다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

#### KO-ETALE-CHOICE-018

원문 표현: `nonseparated singular surface`

선택한 번역: `비분리 특이 곡면`

singular는 하나뿐인이라는 뜻이 아니라 특이점이 있는이라는 수학적 뜻이다. 비분리 조건과 진포함 예시를 모두 복원한다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-019

원문 표현: `quasi-projective`

선택한 번역: `준사영`

준사영이라는 가정 아래 등식이 성립한다는 조건문이다. 단순한 투사 과정이라는 뜻은 배제한다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.

#### KO-ETALE-CHOICE-020

원문 표현: `smooth proper variety`

선택한 번역: `매끄러운 고유 대수다양체`

smooth·proper의 대수기하학적 조건을 보존한다. proper를 적절한으로 옮기지 않는다. 역사적 미해결 여부에 관한 원문 문장을 현재 사실로 업데이트하지 않았다.

원문의 해당 문맥에 대한 의미 판단이다. 수치화된 확률이나 전문가의 승인으로 해석하지 않는다.

전문가의 후속 검토가 특히 유익한 표현이다.


