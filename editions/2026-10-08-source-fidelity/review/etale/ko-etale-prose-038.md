[수정 문맥 색인으로 돌아가기](../ETALE_REVIEW.ko.md)

# KO-ETALE-PROSE-038

`section-feats`

[공식 원문](https://github.com/stacks/stacks-project/blob/a04446e57ec1fbc252a871afcec7752fb2807b14/etale-cohomology.tex#L205)

유한체 계수, 꼬임 계수와 정수 계수의 차이, 2차원 구면과의 위상동형을 복원한다. 원문의 등식과 범위는 유지한다.

### 공식 원문

```tex
\section{Feats of the \'etale topology}
\label{section-feats}

\noindent
For a natural number $n \in \mathbf{N} = \{1, 2, 3, 4, \ldots\}$ it is true that
$$
H_\etale^2 (\mathbf{P}^1_\mathbf{C}, \mathbf{Z}/n\mathbf{Z}) =
\mathbf{Z}/n\mathbf{Z}.
$$
More generally, if $X$ is a complex variety, then its \'etale Betti numbers
with coefficients in a finite field agree with the usual Betti numbers of
$X(\mathbf{C})$, i.e.,
$$
\dim_{\mathbf{F}_q} H_\etale^{2i} (X, \mathbf{F}_q) =
\dim_{\mathbf{F}_q} H_{Betti}^{2i} (X(\mathbf{C}), \mathbf{F}_q).
$$
This is extremely satisfactory. However, these equalities only hold for torsion
coefficients, not in general. For integer coefficients, one has
$$
H_\etale^2 (\mathbf{P}^1_\mathbf{C}, \mathbf{Z}) = 0.
$$
By contrast $H_{Betti}^2(\mathbf{P}^1(\mathbf{C}), \mathbf{Z}) = \mathbf{Z}$
as the topological space $\mathbf{P}^1(\mathbf{C})$ is homeomorphic to
a $2$-sphere.
There are ways to get back to nontorsion coefficients from torsion ones by a
limit procedure which we will come to shortly.





```

### 이전 번역

```tex
\section{에탈의 위업 위상} \label{etale-cohomology-section-feats}

\noindent 자연수 $n \in \mathbf{N} = \{1, 2, 3, 4, \ldots\}$의 경우 $$
H_\etale^2 (\mathbf{P}^1_\mathbf{C}, \mathbf{Z}/n\mathbf{Z}) =
\mathbf{Z}/n\mathbf{Z}.
$$가 참이다. 보다 일반적으로, $X$가 복소다양체인 경우 해당 에탈 베티 수는 유한에서 계수이다. 체는 $X(\mathbf{C})$의 일반적인 Betti 수치와 일치한다. 즉, $$
\dim_{\mathbf{F}_q} H_\etale^{2i} (X, \mathbf{F}_q) =
\dim_{\mathbf{F}_q} H_{Betti}^{2i} (X(\mathbf{C}), \mathbf{F}_q).
$$ 이는 매우 만족스럽습니다. 그러나 이러한 등식은 일반적으로 적용되지 않고 비틀림 계수에만 적용된다. 정수 계수의 경우 $$
H_\etale^2 (\mathbf{P}^1_\mathbf{C}, \mathbf{Z}) = 0.
$$가 있다. 대조적으로 $H_{Betti}^2(\mathbf{P}^1(\mathbf{C}), \mathbf{Z}) = \mathbf{Z}$는 위상 공간 $\mathbf{P}^1(\mathbf{C})$가 $2$ 구와 동형이다. 곧 설명할 극한 절차를 통해 비틀림에서 비꼬임 계수로 돌아가는 방법이 있다.





```

### 수정 번역

```tex
\section{에탈 위상이 이루는 일}
\label{etale-cohomology-section-feats}

\noindent
자연수 $n \in \mathbf{N} = \{1, 2, 3, 4, \ldots\}$에 대해
$$
H_\etale^2 (\mathbf{P}^1_\mathbf{C}, \mathbf{Z}/n\mathbf{Z}) =
\mathbf{Z}/n\mathbf{Z}.
$$
가 성립한다. 더 일반적으로, $X$가 복소다양체이면
유한체를 계수로 하는 에탈 베티 수는 $X(\mathbf{C})$의 통상적인 베티 수와 같다. 즉,
$$
\dim_{\mathbf{F}_q} H_\etale^{2i} (X, \mathbf{F}_q) =
\dim_{\mathbf{F}_q} H_{Betti}^{2i} (X(\mathbf{C}), \mathbf{F}_q).
$$
이다. 이는 매우 만족스러운 결과이다. 다만 이러한 등식은 꼬임 계수에 대해서만 성립하며,
일반적인 계수에 대해서는 성립하지 않는다. 정수 계수에 대해서는
$$
H_\etale^2 (\mathbf{P}^1_\mathbf{C}, \mathbf{Z}) = 0.
$$
이다. 반면 위상공간 $\mathbf{P}^1(\mathbf{C})$는 $2$차원 구면과 위상동형이므로
$H_{Betti}^2(\mathbf{P}^1(\mathbf{C}), \mathbf{Z}) = \mathbf{Z}$이다.
곧 살펴볼 극한 과정을 통해 꼬임 계수에서 비꼬임 계수로 돌아가는 방법들이 있다.


```

### 원문의 표기와 구별할 사항

- 원문의 일반적 베티 수 설명 뒤 표시식이 짝수 차수 2i만 쓰는 점을 번역에서 모든 차수의 식으로 확대하지 않는다.

### 번역 선택과 근거

#### KO-ETALE-CHOICE-150

원문 표현: `coefficients in a finite field`

선택한 번역: `유한체를 계수로 하는`

유한하다는 형용사를 베티 수나 별개의 문장에 붙이지 않는다. 어느 체 위에서 차원을 취하는지 식과 문장을 연결한다.

#### KO-ETALE-CHOICE-151

원문 표현: `torsion coefficients / integer coefficients`

선택한 번역: `꼬임 계수 / 정수 계수`

KMS torsion coefficient와 torsion group의 어형을 참고했다. 이 일치가 모든 계수에 성립한다는 뜻으로 확대하지 않는다.

#### KO-ETALE-CHOICE-152

원문 표현: `homeomorphic to a 2-sphere`

선택한 번역: `2차원 구면과 위상동형`

어느 범주의 동형인지 생략하지 않는다. 원문의 등식과 위상적 근거를 같은 논증으로 연결한다.


