[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-036

`section-prologue`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L81)

양의 표수·사영성·복소점·고차 코호몰로지 소멸과 그 이유를 복원한다. 두 식 안의 잘못된 한국어 조사만 고치고 수학 기호는 보존한다.

### 공식 원문

```tex
\section{Prologue}
\label{section-prologue}

\noindent
These lectures are about another cohomology theory. The first thing to remark
is that the Zariski topology is not entirely satisfactory. One of the main
reasons that it fails to give the results that we would want is that if $X$ is
a complex variety and $\mathcal{F}$ is a constant sheaf then
$$
H^i(X, \mathcal{F}) = 0, \quad \text{ for all } i > 0.
$$
The reason for that is the following. In an irreducible scheme (a variety in
particular), any two nonempty open subsets meet, and so the restriction
mappings of a constant sheaf are surjective. We say that the sheaf is
{\it flasque}. In this case, all higher {\v C}ech cohomology groups vanish, and
so do all higher Zariski cohomology groups. In other words, there are ``not
enough'' open sets in the Zariski topology to detect this higher cohomology.

\medskip\noindent
On the other hand, if $X$ is a smooth projective complex variety, then
$$
H_{Betti}^{2 \dim X}(X (\mathbf{C}), \Lambda) = \Lambda \quad \text{ for }
\Lambda = \mathbf{Z}, \ \mathbf{Z}/n\mathbf{Z},
$$
where $X(\mathbf{C})$ means the set of complex points of $X$. This is a feature
that would be nice to replicate in algebraic geometry. In positive
characteristic in particular.





```

### 이전 번역

```tex
\section{프롤로그} \label{etale-cohomology-section-prologue}

\noindent 이 강의는 또 다른 코호몰로지 이론에 관한 것이다. 비고의 첫 번째 점은 자리스키 위상이 완전히 만족스럽지 않다는 것이다. 우리가 원하는 결과를 제공하지 못하는 주된 이유 중 하나는 $X$가 복소다양체이고 $\mathcal{F}$가 상수층인 경우 $$
H^i(X, \mathcal{F}) = 0, \quad \text{모두를 위해} i > 0.
$$이기 때문이다. 그 이유는 다음과 같습니다. 기약 스킴(특히 다양체)에서는 비어 있지 않은 두 열린 부분집합이 만나므로 상수층의 제한 매핑은 전사이다. 층은 {\it flasque}라고 한다. 이 경우, 모든 상위 Čech 코호몰로지 군이 사라지고 상위 Zariski 코호몰로지 군도 모두 사라집니다. 즉, Zariski 위상에는 이 더 높은 코호몰로지를 감지하기에는 ``충분하지 않습니다'' 열린집합이 있다.

\medskip\noindent 반면, $X$가 매끄러운 투영 복소다양체인 경우 $$
H_{Betti}^{2 \dim X}(X (\mathbf{C}), \Lambda) = \Lambda \quad \text{~을 위한}
\Lambda = \mathbf{Z}, \ \mathbf{Z}/n\mathbf{Z},
$$ 여기서 $X(\mathbf{C})$는 복합체 점의 집합을 의미한다. $X$. 이것은 대수기하학에서 복제하면 좋을 특징이다. 특히 긍정적인 표수에서요.





```

### 수정 번역

```tex
\section{서문}
\label{etale-cohomology-section-prologue}

\noindent
이 강의에서는 또 하나의 코호몰로지 이론을 다룬다.
먼저 지적할 점은 자리스키 위상이 전적으로 만족스럽지는 않다는 것이다.
자리스키 위상에서 원하는 결과를 얻지 못하는 주된 이유 중 하나는,
$X$가 복소다양체이고 $\mathcal{F}$가 상수층이면
$$
H^i(X, \mathcal{F}) = 0, \quad \text{모든 } i > 0.
$$
가 성립한다는 것이다. 그 이유는 다음과 같다.
기약 스킴, 특히 다양체에서는 비어 있지 않은 임의의 두 열린 부분집합이 서로 만나므로,
상수층의 제한 사상들은 전사이다. 이러한 층을 {\it flasque}라 한다.
이 경우 모든 고차 Čech 코호몰로지 군이 소멸하며,
모든 고차 자리스키 코호몰로지 군도 소멸한다.
즉, 자리스키 위상에는 이러한 고차 코호몰로지를 감지할 만큼 열린집합이 ``충분히 많지'' 않다.

\medskip\noindent
반면 $X$가 매끄러운 사영 복소다양체이면
$$
H_{Betti}^{2 \dim X}(X (\mathbf{C}), \Lambda) = \Lambda \quad \text{다음 계수에 대해: }
\Lambda = \mathbf{Z}, \ \mathbf{Z}/n\mathbf{Z},
$$
가 성립한다. 여기서 $X(\mathbf{C})$는 $X$의 복소점들의 집합을 뜻한다.
이와 같은 성질을 대수기하학에서도, 특히 양의 표수에서도 얻을 수 있다면 좋을 것이다.


```

### 번역 선택과 근거

#### KO-ETALE-CHOICE-138

원문 표현: `smooth projective complex variety`

선택한 번역: `매끄러운 사영 복소다양체`

KMS의 projective(사영의), complex projective space(복소사영공간)와 공식 원문 조건을 함께 사용했다. 투영과 복합체라는 일반어 오역을 제거한다.

#### KO-ETALE-CHOICE-139

원문 표현: `positive characteristic`

선택한 번역: `양의 표수`

KMS characteristic의 표수 및 field of prime characteristic 항목은 대수학 의미를 확인한다. positive는 긍정적인 태도가 아니라 0보다 큰 표수이다.

#### KO-ETALE-CHOICE-140

원문 표현: `flasque / surjective restriction maps`

선택한 번역: `flasque / 전사인 제한 사상`

정의에 해당하는 전사성 문장을 유지하고 원문의 flasque를 그대로 둔다. KMS 검색에 관련 항목이 없어 특정 한국어 명칭을 확정된 전거처럼 도입하지 않는다.

#### KO-ETALE-CHOICE-141

원문 표현: `for all / for, inside formulas`

선택한 번역: `모든 / 다음 계수에 대해`

식 속 for를 사람을 위한 말로 옮긴 두 조사를 고친다. 수식의 나머지 기호와 양화 범위는 그대로이다.

#### KO-ETALE-CHOICE-142

원문 표현: `complex points / vanishing`

선택한 번역: `복소점 / 소멸`

복합체의 점이라는 다른 수학적 대상을 뜻하지 않는다. 소멸은 해당 코호몰로지 군이 0임을 표현하며 그 이유도 보존한다.


